// Weak mixed first-moment profiles at mean +1/2. The other endpoint
// exchanges the two feature words of each fixed mixed head.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
using namespace std;
using Four=array<int,4>;

struct Verify {
    array<Four,12> atom{},column{};
    array<int,13> count{},largest{};
    void run(int at,int n){
        if(at<12){
            for(int j=0;j<=n;++j){
                for(int i=0;i<4;++i)column[j][i]+=atom[at][i];
                run(at+1,max(n,j+1));
                for(int i=0;i<4;++i)column[j][i]-=atom[at][i];
            }
            return;
        }
        ++count[n];
        if(n<=3)return;
        Four value{};int score=0; // The full mixed moments of each coordinate vanish.
        for(int y=0;y<(1<<n);++y){
            int hi=max({value[0],value[1],value[2]}),lo=min({value[0],value[1],value[2]});
            score+=max({hi-lo,8+max(hi,-lo)+abs(value[3]),8+2*abs(value[3])});
            if(y+1==(1<<n))break;
            int bit=__builtin_ctz(y+1);
            int flip=((y>>(bit+1))&1)?-2:2;
            for(int i=0;i<4;++i)value[i]+=flip*column[bit][i];
        }
        assert(5*score<=2*(64<<n));
        largest[n]=max(largest[n],score);
    }
    void check(){
        int j=0;
        for(int h=1;h<7;++h)for(int u:{-1,1}){
            for(int i=0;i<3;++i)atom[j][i]=(2+u)*(2*((h>>(2-i))&1)-1);
            atom[j++][3]=u;
        }
        run(0,0);
        const array<int,13> actual={0,0,0,0,408,800,1576,3104,6144,12064,23016,44688,86192};
        assert(actual==largest);
        int total=0;
        for(int n=1;n<=12;n++){total+=count[n];cout<<n<<" "<<count[n]<<" "<<largest[n]<<"/"<<(64<<n)<<"\n";}
        assert(total==4213597);
    }
};
int main(){Verify verify;verify.check();}
