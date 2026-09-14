#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <random>
#include <vector>
using P=std::array<int,30>;
using Scores=std::array<int,15>;
std::array<std::array<int,7>,15> freq;
int affine[15][14][8];
uint64_t evals=0, proposals=0;
std::mt19937 gen(20260911);
std::ofstream out;
int par(int x){return __builtin_parity((unsigned)x);}
void init(){
 for(int z=1;z<16;z++){
  std::vector<int>b;
  for(int a=1;a<16&&b.size()<3;a++)if(!par(a&z)){
   bool in=false;for(int m=0;m<(1<<(int)b.size());m++){
    int v=0;for(int j=0;j<(int)b.size();j++)if((m>>j)&1)v^=b[j];
    if(v==a)in=true;
   }if(!in)b.push_back(a);
  }assert(b.size()==3);
  for(int a=1;a<8;a++){int v=0;for(int j=0;j<3;j++)if((a>>j)&1)v^=b[j];freq[z-1][a-1]=v;}
  std::array<int,8>rows;rows.fill(-1);
  for(int x=0;x<16;x++){int key=0;for(int j=0;j<3;j++)key|=par(x&b[j])<<j;if(rows[key]<0)rows[key]=x;}
  for(int t=0;t<14;t++)for(int x=0;x<8;x++)affine[z-1][t][x]=par(freq[z-1][t/2]&rows[x])^(t%2);
 }
}
int score(const P&p,int h){
 ++evals;
 int names[30],c=0;std::fill(names,names+30,-1);
 int w[14][8]={};
 for(int t=0;t<14;t++){
  int v=p[2*(freq[h][t/2]-1)+t%2];
  if(names[v]<0)names[v]=c++;
  for(int x=0;x<8;x++)w[names[v]][x]+=affine[h][t][x];
 }
 assert(c<=10);
 int sums[1024][8]={};int n=0;
 for(int m=1;m<(1<<c);m++){
  int j=__builtin_ctz((unsigned)m),q=m&(m-1),mx=0;
  for(int x=0;x<8;x++){sums[m][x]=sums[q][x]+w[j][x];mx=std::max(mx,sums[m][x]);}n+=mx;
 }
 return n*(1024/(1<<c));
}
Scores all(const P&p){Scores s;for(int h=0;h<15;h++)s[h]=score(p,h);return s;}
int total(const Scores&s){int n=0;for(int v:s)n+=v;return n;}
bool none(const Scores&s){for(int v:s)if(v==5184)return false;return true;}
int objective(const Scores&s){int n=total(s);for(int v:s)if(v==5184)n-=256;return n;}
void emit(const char*kind,int label,const P&p,const Scores&s){
 out<<"{\"kind\":\""<<kind<<"\",\"label\":"<<label<<",\"tokens\":[";
 for(int j=0;j<30;j++)out<<(j?",":"")<<p[j];out<<"],\"local_units_1024\":[";
 for(int j=0;j<15;j++)out<<(j?",":"")<<s[j];out<<"],\"total_units_1024\":"<<total(s)<<",\"none_sharp\":"<<(none(s)?"true":"false")<<"}\n";
}
P cap(){
 P p;int v[6]={0,1,2,4,8,15};bool seen[16]={};
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int a=v[i]^v[j];assert(!seen[a]);seen[a]=true;p[2*(a-1)]=i;p[2*(a-1)+1]=j;}
 for(int a=1;a<16;a++)assert(seen[a]);return p;
}
int main(int argc,char**argv){
 assert(argc==3);out.open(argv[1]);assert(out);init();P base=cap(),bestcap;Scores bc;int capmax=-1,capnone=0;std::map<int,int>hist;
 for(int q=0;q<32768;q++){
  P p=base;for(int a=0;a<15;a++)if((q>>a)&1)std::swap(p[2*a],p[2*a+1]);
  Scores s=all(p);hist[total(s)]++;if(none(s)){capnone++;if(total(s)>capmax){capmax=total(s);bestcap=p;bc=s;}}
 }assert(capnone>0);emit("cap_complete_max",32768,bestcap,bc);
 int counterexamples=total(bc)>76704?1:0;
 for(int C=5;C<=9;C++){
  P best;Scores bs;int bestsum=-1;
  for(int restart=0;restart<20;restart++){
   P p=base;
   if(restart%4==0){for(int a=0;a<15;a++){p[2*a]=gen()%C;do{p[2*a+1]=gen()%C;}while(p[2*a]==p[2*a+1]);}}
   else {for(int t=0;t<30;t++)if(p[t]>=C){int v;do{v=gen()%C;}while(v==p[t^1]);p[t]=v;}for(int c=6;c<C;c++)p[gen()%30]=c;for(int a=0;a<15;a++)if(gen()%2)std::swap(p[2*a],p[2*a+1]);}
   Scores s=all(p);int obj=objective(s);
   auto save=[&](){if(none(s)&&total(s)>bestsum){bestsum=total(s);best=p;bs=s;}};save();
   for(int step=0;step<1000;step++){
    ++proposals;P q=p;bool changed[15]={};int type=gen()%10;
    if(type<7){int t=gen()%30,v;do{v=gen()%C;}while(v==q[t^1]);q[t]=v;changed[t/2]=true;}
    else if(type<9){int a=gen()%15;std::swap(q[2*a],q[2*a+1]);changed[a]=true;}
    else {int a=gen()%15,b=gen()%15;std::swap(q[2*a],q[2*b]);std::swap(q[2*a+1],q[2*b+1]);changed[a]=changed[b]=true;}
    Scores ns=s;for(int h=0;h<15;h++){bool hit=false;for(int a:freq[h])hit|=changed[a-1];if(hit)ns[h]=score(q,h);}
    int no=objective(ns),temp=1+(999-step)/20;
    if(no>=obj||obj-no<(int)(gen()%(unsigned)temp)){p=q;s=ns;obj=no;save();}
   }
  }
  assert(bestsum>=0);emit("bounded_search_best",C,best,bs);if(bestsum>76704)counterexamples++;
 }
 out.close();std::ofstream summary(argv[2]);
 summary<<"{\"status\":\"complete\",\"cap_orientations\":32768,\"cap_none_sharp\":"<<capnone<<",\"cap_max_units_1024\":"<<capmax<<",\"search_proposals\":"<<proposals<<",\"local_score_calls\":"<<evals<<",\"counterexample_records\":"<<counterexamples<<",\"cap_total_histogram\":{";
 bool first=true;for(auto kv:hist){summary<<(first?"":",")<<"\""<<kv.first<<"\":"<<kv.second;first=false;}summary<<"}}\n";
 std::cout<<"complete: cap orientations 32768, heuristic proposals "<<proposals<<", score calls "<<evals<<"\n";
}
