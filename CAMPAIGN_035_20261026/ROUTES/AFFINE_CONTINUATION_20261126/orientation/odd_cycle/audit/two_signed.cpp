#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <vector>

// Deterministic order for positions 4s+2z+w. The two slices w=z and w=1+z
// must each contain a triangle on the positions 2s+z=1,2,3 to exceed 2/5.
using Edge = std::pair<int,int>;
using Edges = std::array<Edge,8>;
const Edges labels{{{6,7},{8,9},{3,4},{0,1},{1,2},{4,5},{5,3},{2,0}}};

std::array<int,10> part{};
std::array<int,256> unsignedValue{};
std::array<std::array<unsigned char,256>,256> signedValue{};
int byN[11]{}, survivors[11]{}, bestN[11]{}, tests=0;
bool stopOnMiss=false;
int maxNumer=0, maxDenom=1;

void setup(){
    for(int cut=0;cut<256;++cut){
        for(int neg=0;neg<256;++neg){
            int sums[6]{};
            int counts[6]{};
            for(int i=0;i<8;++i)if((cut>>i)&1){
                int s=i>>2,z=i>>1&1,w=i&1;
                int val=((neg>>i)&1)?-1:1;
                auto add=[&](int j,int sign){sums[j]+=sign*val;counts[j]++;};
                if(s)add(0,1);
                if(s^z)add(1,1);
                add(2+w,1);
                add(4+z,s?-1:1);
            }
            int score=0;
            for(int x:sums)score=std::max(score,std::abs(x));
            signedValue[cut][neg]=score;
            unsignedValue[cut]=*std::max_element(counts,counts+6);
        }
    }
}

void check(int v){
    Edges e;
    for(int j=0;j<8;++j){
        e[j]={part[labels[j].first],part[labels[j].second]};
        if(e[j].first==e[j].second)return;
    }
    for(int i=0;i<2;++i){
        int offset=3*i;bool both=true;
        for(int x:{e[i].first,e[i].second}){
            bool found=false;
            for(int j=0;j<3;++j)found|=x==part[offset+j];
            both&=found;
        }
        if(both)return;
    }
    ++byN[v];
    std::vector<std::pair<int,int>> words;
    int total=0;
    // Global sign does not affect absolute row scores.
    for(int y=0;y<(1<<(v-1));++y){
        int cut=0,neg=0;
        for(int i=0;i<8;++i){
            int a=(y>>e[i].first)&1,b=(y>>e[i].second)&1;
            if(a!=b){cut|=1<<i;if(a)neg|=1<<i;}
        }
        words.emplace_back(cut,neg);total+=unsignedValue[cut];
    }
    int denom=8*words.size();
    if(5*total<=2*denom)return;
    ++survivors[v];
    // Reversing all eight edge orientations preserves the objective.
    int hi=0;
    for(int flip=0;flip<128;++flip){
        int num=0;
        for(auto [cut,neg]:words)num+=signedValue[cut][neg^flip];
        hi=std::max(hi,num);
    }
    if(hi*maxDenom>maxNumer*denom){
        maxNumer=hi;maxDenom=denom;
        if(5*hi>2*denom){
            std::cout<<"Opening "<<hi<<"/"<<denom<<" partition ";for(auto x:part)std::cout<<x;std::cout<<std::endl;
            if(stopOnMiss)std::exit(2);
        }
    }
    bestN[v]=std::max(bestN[v],hi);++tests;
}

void grow(int at,int largest){
    if(at==10){check(largest+1);return;}
    for(int i=0;i<=largest+1;++i){
        if(at==1&&i==part[0])continue;
        if(at==2&&(i==part[0]||i==part[1]))continue;
        if(at==4&&i==part[3])continue;
        if(at==5&&(i==part[3]||i==part[4]))continue;
        if((at==7||at==9)&&i==part[at-1])continue;
        part[at]=i;grow(at+1,std::max(largest,i));
    }
}
int main(int argc,char**argv){
    stopOnMiss=argc>1;setup();grow(1,0);
    for(int v=3;v<=10;++v)
        std::cout<<v<<" "<<byN[v]<<" "<<survivors[v]<<" "<<bestN[v]<<" "<<(8<<(v-1))<<"\n";
    std::cout<<"above the unsigned filter "<<tests<<"; best signed "<<maxNumer<<"/"<<maxDenom<<"\n";
}
