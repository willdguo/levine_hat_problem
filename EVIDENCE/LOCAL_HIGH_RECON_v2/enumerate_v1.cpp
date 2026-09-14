#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

using Tuple=std::array<int,14>;
using Perm=std::array<int,14>;
struct Record { Tuple p; int C; int64_t n,d; };
std::vector<Perm> permutations;
std::vector<Record> records;
uint64_t visits[15]={}, rejects[15]={}, scored=0;

int parity(int x) { return __builtin_parity((unsigned)x); }
void build_group() {
    for(int u=1;u<8;++u) for(int v=1;v<8;++v) if(v!=u)
    for(int w=1;w<8;++w) if(w!=u && w!=v && w!=(u^v)) {
        int m[8]={}, inv[8]={};
        for(int a=0;a<8;++a) { m[a]=((a&1)?u:0)^((a&2)?v:0)^((a&4)?w:0); inv[m[a]]=a; }
        for(int j=0;j<2;++j) for(int t=0;t<8;++t) {
            Perm p{};
            for(int a=1;a<8;++a) for(int b=0;b<2;++b) {
                int source=inv[a], q=parity(source&t)^j;
                p[2*(a-1)+b]=2*(source-1)+(b^q);
            }
            permutations.push_back(p);
        }
    }
    if(permutations.size()!=2688) throw std::runtime_error("group size");
    auto copy=permutations; std::sort(copy.begin(),copy.end());
    if(std::unique(copy.begin(),copy.end())!=copy.end()) throw std::runtime_error("duplicate permutation");
}

// A witness can reject a partial tuple only before the first unknown source.
bool is_minimum_prefix(const Tuple& p,int length) {
    for(const auto& g:permutations) {
        int names[14]; std::fill(names,names+14,-1); int next=0;
        for(int i=0;i<length;++i) {
            if(g[i]>=length) break;
            int c=p[g[i]];
            if(names[c]<0) names[c]=next++;
            int z=names[c];
            if(z<p[i]) return false;
            if(z>p[i]) break;
        }
    }
    return true;
}

Record score(const Tuple& p,int C) {
    int rows[14][8]={};
    for(int a=1;a<8;++a) for(int b=0;b<2;++b) for(int x=0;x<8;++x)
        rows[p[2*(a-1)+b]][x]+=parity(a&x)^b;
    int totals[8]={}, oldgray=0; int64_t sum=0;
    for(int mask=0;mask<(1<<C);++mask) {
        int gray=mask^(mask>>1);
        if(mask) {
            int diff=gray^oldgray, c=__builtin_ctz((unsigned)diff), sign=(gray&diff)?1:-1;
            for(int x=0;x<8;++x) totals[x]+=sign*rows[c][x];
        }
        sum+=*std::max_element(totals,totals+8); oldgray=gray;
    }
    int64_t den=int64_t(1)<<C, divisor=std::gcd(sum,den);
    return {p,C,sum/divisor,den/divisor};
}

void enumerate(Tuple& p,int length,int maxclass) {
    ++visits[length];
    if(length>=6 && length%2==0 && !is_minimum_prefix(p,length)) { ++rejects[length]; return; }
    if(length==14) {
        records.push_back(score(p,maxclass+1)); ++scored;
        if(scored%10000==0) std::cerr<<"scored "<<scored<<" complete orbit representatives\n";
        return;
    }
    for(int c=0;c<=maxclass+1;++c) {
        if(length%2==1 && c==p[length-1]) continue;
        p[length]=c; enumerate(p,length+1,std::max(maxclass,c));
    }
}

std::string key(const Tuple& p) {
    const char* digits="0123456789abcd"; std::string s; for(int c:p) s+=digits[c]; return s;
}
void tuple_csv(std::ostream& out,const Tuple& p) {
    out<<'"'; for(int i=0;i<14;++i) { if(i) out<<','; out<<p[i]; } out<<'"';
}
int main(int argc,char**argv) {
    try {
        if(argc!=3) throw std::runtime_error("usage: enumerate reps.csv summary.txt");
        build_group(); Tuple p{}; p[0]=0; enumerate(p,1,0);
        std::sort(records.begin(),records.end(),[](const Record&a,const Record&b){return a.p<b.p;});
        std::ofstream out(argv[1]); if(!out) throw std::runtime_error("output open");
        out<<"key,tuple,classes,score_num,score_den\n";
        uint64_t high=0;
        for(const auto&r:records) {
            out<<key(r.p)<<',';tuple_csv(out,r.p);out<<','<<r.C<<','<<r.n<<','<<r.d<<'\n';
            if(r.n>5*r.d) ++high;
        }
        out.close(); if(!out) throw std::runtime_error("output write");
        std::ofstream summary(argv[2]); if(!summary) throw std::runtime_error("summary open");
        summary<<"status=candidate\ngroup_permutations="<<permutations.size()<<"\norbit_representatives="<<records.size()<<"\nhigh_orbit_representatives="<<high<<'\n';
        for(int n=1;n<=14;++n) summary<<"depth="<<n<<" visited="<<visits[n]<<" rejected="<<rejects[n]<<'\n';
        summary.close(); if(!summary) throw std::runtime_error("summary write");
        std::cout<<"complete representatives="<<records.size()<<" high="<<high<<'\n';
    } catch(const std::exception&e) { std::cerr<<"ERROR "<<e.what()<<'\n';return 1; }
}
