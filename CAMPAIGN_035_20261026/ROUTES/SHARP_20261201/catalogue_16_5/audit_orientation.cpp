// Independently reconstruct each emitted orientation mask from its decoder convention,
// and recompute the unweighted antipodal total from literal directed endpoints.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>

int main() {
    std::array<unsigned,16> simplex{};
    for(unsigned r=0;r<16;++r)for(unsigned v=1;v<16;++v)
        simplex[r] |= __builtin_parity(r&v)<<(v-1);
    constexpr unsigned full=32767;
    std::array<unsigned,15> basis{};
    for(unsigned word:{simplex[1],simplex[2],simplex[4],simplex[8],full}) {
        for(int i=14;i>=0;--i) if(word&(1u<<i)) {
            if(basis[i])word^=basis[i];
            else {basis[i]=word;break;}
        }
    }
    std::vector<int> free;
    for(int i=14;i>=0;--i)if(!basis[i])free.push_back(i);
    assert(free==std::vector<int>({11,9,8,7,5,4,3,2,1,0}));
    std::string line;int checked=0;
    while(std::getline(std::cin,line)){
        std::istringstream fields(line);
        int orient,claimed,half;
        assert(fields>>orient>>claimed>>half);
        std::vector<int> stars;
        int s;
        while(fields>>s)stars.push_back(s);
        assert(fields.eof()&&stars.size()>1&&stars.size()<24&&half==(1<<(stars.size()-1)));
        std::array<unsigned,15> hi{},lo{};
        for(int i=0;i<15;++i){
            std::vector<int> ends;
            for(unsigned j=0;j<stars.size();++j)if(stars[j]&(1<<i)) ends.push_back(j);
            assert(ends.size()==2);
            auto it=std::find(free.begin(),free.end(),i);
            bool flip=(it!=free.end()) && ((orient>>(it-free.begin()))&1);
            hi[i]=ends[flip];lo[i]=ends[!flip];
        }
        // Fix the final physical bit, retaining exactly one representative per antipodal pair.
        int sum=0;
        for(int x=0;x<half;++x){
            std::array<int,16> H{};
            for(int j=0;j<15;++j) H[j+1]=((x>>hi[j])&1)-((x>>lo[j])&1);
            for(int stride=1;stride<16;stride*=2)
                for(int base=0;base<16;base+=2*stride)for(int i=0;i<stride;++i){
                    int u=H[base+i],v=H[base+i+stride];
                    H[base+i]=u+v;H[base+i+stride]=u-v;
                }
            auto mm=std::minmax_element(H.begin(),H.end());
            assert(((*mm.second-*mm.first)&1)==0);
            sum+=(*mm.second-*mm.first)/2;
        }
        assert(sum==claimed&&sum>6*half);
        ++checked;
    }
    std::cout<<checked<<" signed record totals matched\n";
}
