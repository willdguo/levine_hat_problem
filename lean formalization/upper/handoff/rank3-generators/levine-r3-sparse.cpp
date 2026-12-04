#include <array>
#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstring>
using namespace std;
uint16_t simplex[16],orient[1024],syn[32768],pop[32768];
array<vector<uint8_t>,32768> bank;uint8_t caps[32768];
const vector<uint8_t>& profile(int cut){
  auto& v=bank[cut];
  if(v.empty()){
    v.resize(1024);
    for(int z=0;z<1024;z++){
      int l=99,h=0;for(int a=0;a<16;a++){int t=pop[cut&(orient[z]^simplex[a])];l=min(l,t);h=max(h,t);}
      v[z]=h-l;
    }
    caps[cut]=*max_element(v.begin(),v.end());
  }
  return v;
}
int main(){
 const int positions[]={11,9,8,7,5,4,3,2,1,0};
 for(int i=0;i<32768;i++)pop[i]=__builtin_popcount(i);
 for(int a=0;a<16;a++)for(int j=0;j<15;j++)simplex[a]|=(pop[a&(j+1)]&1)<<j;
 for(int z=0;z<1024;z++){for(int j=0;j<10;j++)orient[z]|=((z>>j)&1)<<positions[j];for(int p=0;p<16;p++)syn[orient[z]^simplex[p]]=syn[32767^orient[z]^simplex[p]]=z;}
 int k,id,m;
 while(scanf("%d%d%d",&k,&id,&m)==3){
   int s[12],ng[12]={},seen=0; for(int j=0;j<m;j++){scanf("%d",&s[j]);ng[j]=s[j]&seen;seen|=s[j];}
   int words=1<<(m-1),cost=0,cut=0,n=0;
   vector<int16_t> delta(words*1024);vector<int> cand; vector<int16_t> full(1024);
   for(int t=0;t<words;t++){
     if(t){int b=__builtin_ctz(t);cut^=s[b];n^=ng[b];}
     int x=t^(t>>1);auto& v=profile(cut);int sh=syn[n];cost+=caps[cut];
     bool change=false;
     for(int z=0;z<1024;z++){int d=caps[cut]-v[z^sh];delta[x*1024+z]=d;full[z]+=d;change|=d!=0;}
     if(change)cand.push_back(x);
   }
   int need=cost-6*words; vector<int16_t> due(1024);for(int z=0;z<1024;z++)due[z]=(full[z]>=need ? max(need,0):0);
   vector<int> selected;
   while(!cand.empty()){
     int best=0,pos=-1;
     for(int i=0;i<cand.size();i++){unsigned gain=0;auto* d=delta.data()+1024*cand[i];for(int z=0;z<1024;z++) gain+=min(due[z],d[z]);
       if(gain>best){best=gain;pos=i;}}
     if(!best)break;
     int x=cand[pos];selected.push_back(x);swap(cand[pos],cand.back());cand.pop_back();
     for(int z=0;z<1024;z++)due[z]=max(0,(int)due[z]-delta[1024*x+z]);
   }
   for(int z=0;z<1024;z++)if(due[z])return 2;
   printf("%d %d %d %d %d",k,id,words,need,(int)selected.size());
   for(int x:selected)printf(" %d",x);printf("\n");
 }
}
