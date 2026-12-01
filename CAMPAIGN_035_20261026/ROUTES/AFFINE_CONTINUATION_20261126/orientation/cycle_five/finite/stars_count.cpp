// Count labelled physical incidence multisets on the rank-3,4,5 residual spaces.
#include <array>
#include <algorithm>
#include <cassert>
#include <vector>
#include <iostream>
using namespace std;
int h[256],rank_bad[9];long long graphs[9],total_signs[9],max_graph=0,vertices[17];
int rank_of(const vector<int>& rows) {
 int b[8]={},r=0;for(int x:rows){while(x){int v=31-__builtin_clz(unsigned(x));if(!b[v]){b[v]=x;r++;break;}x^=b[v];}}return r;
}
void inspect(const int* states,int r) {
 if(!r||r>5)return;
 int ns=1<<r,full=0,sum=0;for(int j=0;j<ns;j++){full|=states[j];sum+=h[states[j]];}
 if(full!=255||5*sum<=16*ns)return;
 ++rank_bad[r];auto before=graphs[r];
 vector<int> star;vector<int> through[8];
 for(int i=1;i<ns;i++)for(int t=0;t<8;t++)if(states[i]&(1<<t))through[t].push_back(states[i]);
 for(auto& list:through)sort(list.begin(),list.end());
 auto visit=[&](auto&& self,int once,int twice,int prev_bit,int prev_mask)->void{
  if(twice==255){if(rank_of(star)!=r)return;++graphs[r];vertices[star.size()]++;total_signs[r]+=1LL<<star.size();return;}
  if(star.size()>=2*r)return;
  int t=__builtin_ctz(unsigned(255^twice));
  for(int s:through[t]){if((twice&s)||(prev_bit==t&&s<prev_mask))continue;
   star.push_back(s);self(self,once|s,twice|(once&s),t,s);star.pop_back();}
 };
 visit(visit,0,0,-1,0);max_graph=max(max_graph,graphs[r]-before);
}
int main(){
 for(int x=0;x<256;x++)for(int p:{102,105,170,15,240,85,150,153})h[x]=max(h[x],__builtin_popcount(unsigned(x&p)));
 for(int piv=1;piv<256;piv++){
  vector<int> bits;for(int t=0;t<8;t++)if(piv>>t&1)bits.push_back(t);
  int vals[256]={};
  auto sub=[&](auto&& self,int i)->void{
   if(i==bits.size()){inspect(vals,i);return;}
   int t=bits[i],opt=(255^piv)&(256-(2<<t));
   for(int s=opt;;s=(s-1)&opt){int v=(1<<t)|s;
    for(int k=0;k<(1<<i);k++)vals[k+(1<<i)]=v^vals[k];self(self,i+1);if(!s)break;}
  };sub(sub,0);
 }
 for(int r=1;r<=5;r++)cout<<r<<" residual "<<rank_bad[r]<<" graphs "<<graphs[r]<<" total signs "<<total_signs[r]<<"\n";
 cout<<"max graphs per code "<<max_graph<<"\n";for(int j=0;j<17;j++)if(vertices[j])cout<<j<<" => "<<vertices[j]<<"\n";
}
