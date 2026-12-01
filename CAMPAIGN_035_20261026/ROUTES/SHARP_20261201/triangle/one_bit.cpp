// Enumerate the physical label partitions on mixed head words with one extra hat.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>

using Word = std::array<int,4>;

int main() {
    std::vector<Word> partition;
    // Restricted-growth strings list the equality patterns of four labels.
    for (int b=0;b<=1;++b)
        for (int c=0;c<=std::max(0,b)+1;++c)
            for (int d=0;d<=std::max(b,c)+1;++d)
                partition.push_back({0,b,c,d});
    assert(partition.size()==15 && (partition[6]==Word{0,1,0,1}));

    const int expected[13]={0,0,0,0,200,608,1376,2928,5840,11648,23072,44208,84864};
    int worst[13]={},totals[13]={},tested=0,exceptions=0;
    int with_outside[3]={};
    for (int i=0;i<15;++i) for (int j=0;j<15;++j) for (int k=0;k<15;++k) {
        std::array<int,3> ids={i,j,k},width={},offset={};
        int n=0;
        for (int a=0;a<3;++a) {
            offset[a]=n;
            width[a]=*std::max_element(partition[ids[a]].begin(),partition[ids[a]].end())+1;
            n+=width[a];
        }
        if(n==3) continue;
        std::vector<int> values((n+2)*(n+2),0);
        int words=0;
        for (int y=0;y<(1<<n);++y) {
            bool same=true;
            for (int a=0;a<3;++a) {
                int mask=(1<<width[a])-1;
                int word=(y>>offset[a])&mask;
                same &= (word==0 || word==mask);
            }
            if (same) continue;
            ++words;
            Word h{};
            for (int a=0;a<3;++a) for (int free=0;free<2;++free) for(int u=0;u<2;++u) {
                int label=offset[a]+partition[ids[a]][2*free+u];
                int sign=2*((y>>label)&1)-1;
                h[a]+=sign;
                h[(a+1)%3]-=sign;
                h[(a+2)%3]+=(2*free-1)*sign;
                h[3]+=(2*u-1)*sign;
            }
            const int base=std::max({h[0],h[1],h[2],4});
            for (int extra=0;extra<4;++extra) {
                int signs=y+(extra<<n);
                for(int b=0;b<n+2;++b) for(int c=0;c<n+2;++c) {
                    int adjustment=4*(((signs>>b)&1)-((signs>>c)&1));
                    values[b*(n+2)+c]+=std::max(base,h[3]+adjustment);
                }
            }
        }
        assert(words==(1<<n)-8);
        const int numerator=*std::max_element(values.begin(),values.end());
        const int denominator=64*words;
        if(5*numerator>2*denominator) {
            assert(n==4 && i+j+k==6 && std::count(ids.begin(),ids.end(),6)==1);
            for (int b=0;b<n+2;++b) for (int c=0;c<n+2;++c) {
                int outside=int(b>=n)+int(c>=n);
                with_outside[outside]=std::max(with_outside[outside],values[b*(n+2)+c]);
            }
            ++exceptions;
        } else {
            worst[n]=std::max(worst[n],numerator);
            // Weighted slack relative to 2/5 on the disagreement branch.
            assert(320LL*(2LL*denominator-5*numerator)>=(1LL<<n)*320);
        }
        ++totals[n]; ++tested;
    }
    assert(tested==3374 && exceptions==3);
    assert(with_outside[0]==208 && with_outside[1]==184 && with_outside[2]==172);
    for(int n=4;n<=12;++n) {
        assert(worst[n]==expected[n]);
        std::cout<<n<<" "<<totals[n]<<" "<<worst[n]<<"/"<<64*((1<<n)-8)<<"\n";
    }
    std::cout<<"Exceptional upper numerators over 512: "<<with_outside[0]<<" "<<with_outside[1]<<" "<<with_outside[2]<<"\n";
}
