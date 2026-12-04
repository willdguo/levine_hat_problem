#include <array>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstring>
using namespace std;
uint16_t simplex[16],orient[1024],syn[32768],pop[32768];
array<vector<uint8_t>,32768> bank;
const vector<uint8_t>& profile(int cut){
  auto& v=bank[cut];
  if(v.empty()){
    v.resize(1024);
    for(int z=0;z<1024;z++){
      int l=99,h=0;
      for(int a=0;a<16;a++){int t=pop[cut&(orient[z]^simplex[a])];l=min(l,t);h=max(h,t);}
      v[z]=h-l;
    }
  }
  return v;
}
int main(){
 const int positions[]={11,9,8,7,5,4,3,2,1,0};
 for(int i=0;i<32768;i++) pop[i]=__builtin_popcount(i);
 for(int a=0;a<16;a++) for(int j=0;j<15;j++) simplex[a]|=(pop[a&(j+1)]&1)<<j;
 for(int z=0;z<1024;z++){
   for(int j=0;j<10;j++) orient[z]|=((z>>j)&1)<<positions[j];
   for(int p=0;p<16;p++) syn[orient[z]^simplex[p]]=syn[32767^orient[z]^simplex[p]]=z;
 }
 int k,id,m;long long scanned=0;
 while(scanf("%d%d%d",&k,&id,&m)==3){
  int stars[12],negative[12]={},seen=0;
  for(int j=0;j<m;j++){scanf("%d",&stars[j]);negative[j]=stars[j]&seen;seen|=stars[j];}
  array<uint16_t,1024> sum{};
  // Complementary local words have equal widths, since all crossing signs reverse together.
  int cut=0,n=0,words=1<<(m-1);
  for(int t=0;t<words;t++){
    if(t){int b=__builtin_ctz(t);cut^=stars[b];n^=negative[b];}
    const auto& v=profile(cut);int shift=syn[n];
    for(int z=0;z<1024;z++)sum[z]+=v[z^shift];
  }
  int bad=0;for(int z=0;z<1024;z++)bad+=sum[z]>6*words;
  if(bad){printf("%d %d %d",k,id,bad);for(int z=0;z<1024;z++)if(sum[z]>6*words)printf(" %d",z);printf("\n");}
  scanned++;
 }
 fprintf(stderr,"%lld scanned\n",scanned);
}
