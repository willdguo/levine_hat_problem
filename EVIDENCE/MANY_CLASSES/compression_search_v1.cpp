#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>

// Discovery only. No claim of complete coverage over all partitions.
// Token index 2*(a-1)+b; a=1,...,15; b=0,1. Classes are zero-based.
using Partition = std::array<int,30>;
using Row = std::array<int,16>;
using Clock = std::chrono::steady_clock;
constexpr std::uint64_t SEED = 314159265358979ULL;
constexpr int RESTARTS = 64;
constexpr int PROPOSALS = 75;
constexpr int SECONDS = 120;
std::mt19937_64 rng(SEED);

int parity(int a) { return __builtin_parity(static_cast<unsigned>(a)); }
int canonicalize(Partition &p) {
    std::array<int,30> names; names.fill(-1); int n=0;
    for (int &c:p) { if (names[c]<0) names[c]=n++; c=names[c]; }
    return n;
}
int count_classes(const Partition &p) {
    return 1+*std::max_element(p.begin(),p.end());
}
bool separated(const Partition &p) {
    for(int a=0;a<15;++a) if(p[2*a]==p[2*a+1]) return false;
    return true;
}
std::vector<Row> vectors(const Partition &p,int z=0) {
    const int c=count_classes(p);
    std::vector<Row> raw(c); std::vector<bool> used(c,false);
    for(int a=1;a<=15;++a) {
        if(z && parity(a&z)) continue;
        for(int b=0;b<2;++b) {
            int k=p[2*(a-1)+b]; used[k]=true;
            for(int x=0;x<16;++x) raw[k][x]+=parity(a&x)^b;
        }
    }
    std::vector<Row> out;
    for(int k=0;k<c;++k) if(used[k]) out.push_back(raw[k]);
    return out;
}
std::int64_t numerator(const std::vector<Row> &v) {
    Row row{}; std::int64_t total=0; unsigned previous=0;
    for(unsigned i=1;i<(1U<<v.size());++i) {
        unsigned gray=i^(i>>1), changed=gray^previous;
        int k=__builtin_ctz(changed), sign=(gray&changed)?1:-1;
        int maximum=0;
        for(int x=0;x<16;++x) {
            row[x]+=sign*v[k][x]; maximum=std::max(maximum,row[x]);
        }
        total+=maximum; previous=gray;
    }
    return total;
}
std::array<bool,15> sharp_planes(const Partition &p) {
    std::array<bool,15> sharp{};
    for(int z=1;z<=15;++z) {
        auto v=vectors(p,z); auto n=numerator(v);
        sharp[z-1]=(16*n==81*(std::int64_t(1)<<v.size()));
    }
    return sharp;
}
bool none_sharp(const Partition &p) {
    auto sharp=sharp_planes(p);
    return std::none_of(sharp.begin(),sharp.end(),[](bool b){return b;});
}
struct Merge { int left,right; std::int64_t num,drop; };
struct Evaluation {
    std::int64_t num=0, minimum_drop=std::numeric_limits<std::int64_t>::max();
    std::vector<Merge> merges;
};
Evaluation evaluate(const Partition &p) {
    auto v=vectors(p); int c=v.size(); Evaluation e; e.num=numerator(v);
    bool adjacent[30][30]{};
    for(int a=0;a<15;++a) adjacent[p[2*a]][p[2*a+1]]=adjacent[p[2*a+1]][p[2*a]]=true;
    for(int l=0;l<c;++l) for(int r=l+1;r<c;++r) if(!adjacent[l][r]) {
        auto w=v;
        for(int x=0;x<16;++x) w[l][x]+=w[r][x];
        w.erase(w.begin()+r);
        auto n=numerator(w), drop=e.num-2*n;
        e.merges.push_back({l,r,n,drop});
        e.minimum_drop=std::min(e.minimum_drop,drop);
    }
    if(e.merges.empty()) throw std::runtime_error("No permitted merge");
    return e;
}
Partition pi10() {
    Partition p{};
    for(int a=1;a<=15;++a) {
        if(a==8) {p[2*(a-1)]=8;p[2*(a-1)+1]=9;}
        else {p[2*(a-1)]=0;p[2*(a-1)+1]=a&7;}
    }
    canonicalize(p); return p;
}
void derived_checks() {
    auto p=pi10(); auto e=evaluate(p);
    if(e.num!=10682 || e.merges.size()!=37 || !separated(p) || !none_sharp(p))
        throw std::runtime_error("pi10 derived check failed");
    int neutral=0,lower=0;
    for(auto m:e.merges) {neutral+=(m.drop==0);lower+=(m.drop==38);}
    if(neutral!=16 || lower!=21) throw std::runtime_error("pi10 merge table failed");
    p[0]=10; p[16]=10; canonicalize(p);
    if(count_classes(p)!=11 || numerator(vectors(p))!=21204 || !none_sharp(p))
        throw std::runtime_error("pi11 derived check failed");
    std::cout<<"Derived exact checks passed: pi10, all 37 merges, pi11, 30 local restrictions.\n";
}
Partition random_partition() {
    Partition p; for(int i=0;i<30;++i) p[i]=i;
    while(count_classes(p)>10) {
        int c=count_classes(p),l=rng()%c,r=rng()%c;
        if(l==r) continue;
        bool valid=true;
        for(int a=0;a<15;++a)
            if((p[2*a]==l&&p[2*a+1]==r)||(p[2*a]==r&&p[2*a+1]==l)) valid=false;
        if(!valid) continue;
        for(int &v:p) if(v==r) v=l;
        canonicalize(p);
    }
    return p;
}
Partition mutate(const Partition &p) {
    for(int attempt=0;attempt<200;++attempt) {
        Partition q=p;
        if(rng()%2) {
            int t=rng()%30,k=rng()%10; q[t]=k;
        } else {
            int t=rng()%30,u=rng()%30; std::swap(q[t],q[u]);
        }
        if(separated(q)&&canonicalize(q)==10&&q!=p) return q;
    }
    return p;
}
void write_result(const std::string &path,const Partition &p,const Evaluation &e,
                  int evaluated,int completed,bool timed_out,double elapsed) {
    std::ofstream o(path); if(!o) throw std::runtime_error("Cannot open result");
    o<<"{\n  \"schema\": \"compression-search-v1\",\n  \"seed\": "<<SEED
     <<",\n  \"scope\": \"C=10 discovery, not exhaustive partition coverage\",\n"
     <<"  \"evaluated\": "<<evaluated<<",\n  \"completed_restarts\": "<<completed
     <<",\n  \"timed_out\": "<<(timed_out?"true":"false")
     <<",\n  \"elapsed_seconds\": "<<elapsed
     <<",\n  \"all_separated\": "<<(separated(p)?"true":"false")
     <<",\n  \"none_sharp\": "<<(none_sharp(p)?"true":"false")
     <<",\n  \"class_count\": 10,\n  \"token_class\": [";
    for(int i=0;i<30;++i) o<<(i?",":"")<<p[i];
    o<<"],\n  \"score_numerator\": "<<e.num<<",\n  \"score_denominator\": 1024,\n"
     <<"  \"minimum_merge_drop_numerator\": "<<e.minimum_drop
     <<",\n  \"minimum_merge_drop_denominator\": 1024,\n  \"local_scores\": [";
    for(int z=1;z<=15;++z) {
        auto v=vectors(p,z);
        o<<(z>1?",":"")<<"{\"normal\":"<<z<<",\"numerator\":"<<numerator(v)
         <<",\"denominator\":"<<(1<<v.size())<<"}";
    }
    o<<"],\n  \"permitted_merges\": [\n";
    for(std::size_t i=0;i<e.merges.size();++i) {
        auto m=e.merges[i];
        o<<(i?",\n":"")<<"    {\"left\":"<<m.left<<",\"right\":"<<m.right
         <<",\"score_numerator\":"<<m.num<<",\"score_denominator\":512,\"drop_numerator\":"<<m.drop<<"}";
    }
    o<<"\n  ],\n  \"strict_loss_witness\": "<<(e.minimum_drop>0?"true":"false")<<"\n}\n";
}
int main(int argc,char **argv) {
    try {
        if(argc!=2) throw std::runtime_error("Expected one result path");
        derived_checks(); auto start=Clock::now();
        auto elapsed=[&](){return std::chrono::duration<double>(Clock::now()-start).count();};
        Partition best=pi10(); Evaluation best_e=evaluate(best);
        int evaluated=1,completed=0; bool timed_out=false,found=false;
        for(int restart=0;restart<RESTARTS&&!found;++restart) {
            Partition current=(restart==0)?pi10():random_partition();
            Evaluation cur=evaluate(current); ++evaluated;
            for(int step=0;step<PROPOSALS;++step) {
                if(elapsed()>=SECONDS) {timed_out=true;break;}
                Partition trial=mutate(current); Evaluation next=evaluate(trial); ++evaluated;
                bool promising=next.minimum_drop>best_e.minimum_drop ||
                    (next.minimum_drop==best_e.minimum_drop&&next.num>best_e.num);
                if(promising&&none_sharp(trial)) {
                    best=trial; best_e=next;
                    std::cout<<"Best at evaluation "<<evaluated<<": "<<best_e.num
                             <<"/1024, minimum drop "<<best_e.minimum_drop<<"/1024\n";
                    if(best_e.minimum_drop>0) {found=true;break;}
                }
                bool improve=next.minimum_drop>cur.minimum_drop ||
                    (next.minimum_drop==cur.minimum_drop&&next.num>=cur.num);
                if(improve || rng()%16==0) {current=trial;cur=next;}
            }
            if(timed_out) break; ++completed;
        }
        write_result(argv[1],best,best_e,evaluated,completed,timed_out,elapsed());
        std::cout<<"Completed discovery. Strict-loss witness: "<<(found?"yes":"no")
                 <<"; evaluated "<<evaluated<<" candidates in "<<elapsed()<<" seconds.\n";
        return 0;
    } catch(const std::exception &e) {std::cerr<<e.what()<<"\n";return 1;}
}
