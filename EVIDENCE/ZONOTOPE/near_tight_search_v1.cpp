#include <array>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
using Partition=std::array<std::array<int,2>,15>;
int chi[16][16]; unsigned long long evaluations=0;
int maxsum(const Partition&p,int C,int plane=0){
 int q[8][16]={};
 for(int a=1;a<16;++a){if(plane&&__builtin_parity(unsigned(a&plane)))continue;
  for(int x=0;x<16;++x){q[p[a-1][0]][x]+=chi[a][x];q[p[a-1][1]][x]-=chi[a][x];}}
 int f[16]={},total=0,prev=0;
 for(int k=1;k<(1<<C);++k){int g=k^(k>>1),ch=g^prev,c=__builtin_ctz(unsigned(ch)),s=(g&ch)?2:-2,best=-1000;
  for(int x=0;x<16;++x){f[x]+=s*q[c][x];best=std::max(best,f[x]);}total+=best;prev=g;}
 ++evaluations;return total;
}
struct Local{std::array<int,15> values;int sum=0,sharp=0;};
Local locals(const Partition&p,int C){Local r;for(int z=1;z<16;++z){int s=maxsum(p,C,z);r.values[z-1]=s;r.sum+=s;r.sharp+=(4*s==25*(1<<C));}return r;}
std::string frac(long long n,long long d){auto g=std::gcd(n,d);return std::to_string(n/g)+"/"+std::to_string(d/g);}
void emit(std::ofstream&out,const Partition&p,int C,const Local&r){
 long long states=1<<C,den=4*states;int global=maxsum(p,C);
 out<<"classes="<<C<<"\nendpoints=";for(auto e:p)out<<"("<<e[0]<<","<<e[1]<<")";
 out<<"\nlocal_sum_raw="<<r.sum<<"\nsharp_count="<<r.sharp<<"\nA4="<<frac(30*states+global,den)<<"\n";
 for(int z=1;z<16;++z)out<<"H"<<z<<"_raw="<<r.values[z-1]<<" A3="<<frac(14*states+r.values[z-1],den)<<"\n";
 out<<"D="<<frac(735*states-8*r.sum,32*states)<<"\nmean_Delta="<<frac(r.sum-7*global,den)<<"\n";out.flush();
}
int main(int argc,char**argv){if(argc!=2)return 2;std::ofstream out(argv[1]);if(!out)return 3;
 for(int a=1;a<16;++a)for(int x=0;x<16;++x)chi[a][x]=__builtin_parity(unsigned(a&x))?-1:1;
 std::mt19937 gen(20260912);std::uniform_real_distribution<double>unif(0,1);auto begin=std::chrono::steady_clock::now();
 for(int C:{5,6,7,8}){int best=-1;Partition bestp{};Local bestl;
  for(int restart=0;restart<60;++restart){Partition p;int deg[8]={};bool valid=false;
   while(!valid){std::fill(deg,deg+8,0);for(auto&e:p){e[0]=gen()%C;do{e[1]=gen()%C;}while(e[1]==e[0]);++deg[e[0]];++deg[e[1]];}valid=true;for(int c=0;c<C;++c)if(!deg[c])valid=false;}
   Local cur=locals(p,C);double objective=double(cur.sum)/(1<<C)-8*cur.sharp;
   for(int step=0;step<1200;++step){int a=gen()%15,b=gen()%2,old=p[a][b],next=gen()%C;if(next==old||next==p[a][1-b]||deg[old]==1)continue;
    p[a][b]=next;--deg[old];++deg[next];Local trial=locals(p,C);double value=double(trial.sum)/(1<<C)-8*trial.sharp;
    double temp=std::max(0.02,0.8*(1-double(step)/1200));
    if(value>=objective||unif(gen)<std::exp((value-objective)/temp)){cur=trial;objective=value;}else{p[a][b]=old;++deg[old];--deg[next];}
    if(cur.sharp==0&&cur.sum>best){best=cur.sum;bestp=p;bestl=cur;}
   }
  }
  if(best<0)out<<"no_feasible_saved_for_C="<<C<<"\n";else{Local check=locals(bestp,C);if(check.sum!=best||check.sharp)return 4;emit(out,bestp,C,check);}
 }
 out<<"evaluations="<<evaluations<<"\nelapsed_seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 std::cout<<"Completed bounded witness search; exact records saved.\n";
}
