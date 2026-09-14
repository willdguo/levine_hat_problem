#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>

// Independent finite enumeration of all separated partitions of the fourteen
// rank-three tokens. No files, arguments, randomness, or external data are read.
static int cls[14];
static std::uint64_t counts[15][8]{};
static std::uint64_t maxima[15][8]{};
static std::uint64_t lowmaxima[15][8]{};
static std::uint64_t equal5[15][8]{};
static std::uint64_t above5[15][8]{};
static std::array<int,14> witness[15][8];
static std::uint64_t total=0;

static int root(int *p,int a) {
    while(p[a]!=a) a=p[a];
    return a;
}
static void evaluate(int C) {
    int parent[14];
    for(int c=0;c<C;++c) parent[c]=c;
    int rank=0;
    int weight[14][8]{};
    for(int a=1;a<=7;++a) {
        int u=cls[2*(a-1)],v=cls[2*(a-1)+1];
        int ru=root(parent,u),rv=root(parent,v);
        if(ru!=rv) {parent[ru]=rv;++rank;}
        for(int x=0;x<8;++x) {
            unsigned q=static_cast<unsigned>(a & x);
            int parity=0;
            while(q) {parity^=q&1U;q>>=1;}
            weight[u][x]+=parity;
            weight[v][x]+=1-parity;
        }
    }
    int score[8]{};
    unsigned oldgray=0;
    std::uint64_t numerator=0;
    for(unsigned i=1;i<(1U<<C);++i) {
        unsigned gray=i^(i>>1),changed=gray^oldgray;
        int c=0;
        while((changed & 1U)==0) {++c;changed>>=1;}
        int sign=(gray & (1U<<c)) ? 1 : -1;
        int maximum=0;
        for(int x=0;x<8;++x) {
            score[x]+=sign*weight[c][x];
            maximum=std::max(maximum,score[x]);
        }
        numerator+=static_cast<std::uint64_t>(maximum);
        oldgray=gray;
    }
    std::uint64_t scaled=numerator<<(14-C);
    ++counts[C][rank];++total;
    if(scaled<=81920) lowmaxima[C][rank]=std::max(lowmaxima[C][rank],scaled);
    if(scaled==81920) ++equal5[C][rank];
    if(scaled>81920) ++above5[C][rank];
    if(scaled>maxima[C][rank]) {
        maxima[C][rank]=scaled;
        std::copy(cls,cls+14,witness[C][rank].begin());
    }
}
static void enumerate(int pos,int C) {
    if(pos==14) {evaluate(C);return;}
    for(int c=0;c<=C;++c) {
        if((pos&1) && c==cls[pos-1]) continue;
        cls[pos]=c;
        enumerate(pos+1,C+(c==C));
    }
}
int main() {
    cls[0]=0;
    enumerate(1,1);
    std::cout << "Exact scaled scores have denominator 16384.\n";
    std::cout << "C graphic_rank partitions max_scaled_score max_scaled_at_most_5 equal_5 above_5 witness_RGS\n";
    for(int C=2;C<=14;++C) for(int r=1;r<=7;++r) if(counts[C][r]) {
        std::cout<<C<<' '<<r<<' '<<counts[C][r]<<' '<<maxima[C][r]<<' '<<lowmaxima[C][r]<<' '<<equal5[C][r]<<' '<<above5[C][r]<<' ';
        for(int t=0;t<14;++t) std::cout<<(t ? "," : "")<<witness[C][r][t];
        std::cout<<'\n';
    }
    std::cout<<"TOTAL "<<total<<'\n';
}
