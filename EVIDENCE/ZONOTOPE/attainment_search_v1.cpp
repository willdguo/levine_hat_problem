#include <array>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
using Edge=std::array<int,2>;
using Partition=std::array<Edge,15>;
int chi[16][16];
unsigned long long evaluations=0;
int maxsum(const Partition& p,int C,int plane=0) {
  int q[6][16]={};
  for(int a=1;a<16;++a) {
    if(plane && __builtin_parity(unsigned(a&plane))) continue;
    for(int x=0;x<16;++x) {
      q[p[a-1][0]][x]+=chi[a][x];
      q[p[a-1][1]][x]-=chi[a][x];
    }
  }
  int f[16]={},total=0,prev=0;
  for(int k=1;k<(1<<C);++k) {
    int gray=k^(k>>1), changed=gray^prev;
    int c=__builtin_ctz(unsigned(changed));
    int s=(gray&changed)?2:-2;
    int best=-1000;
    for(int x=0;x<16;++x) {
      f[x]+=s*q[c][x];
      best=std::max(best,f[x]);
    }
    total+=best; prev=gray;
  }
  ++evaluations;
  return total;
}
std::string frac(int n,int d){int g=std::gcd(n,d);return std::to_string(n/g)+"/"+std::to_string(d/g);}
void emit(std::ofstream& out,const Partition&p,int C,int score) {
  out<<"classes="<<C<<"\n";
  int den=4*(1<<C);
  out<<"global_max_sum="<<score<<"\nA4="<<frac(30*(1<<C)+score,den)<<"\n";
  out<<"endpoints_in_frequency_order=";
  for(auto e:p)out<<"("<<e[0]<<","<<e[1]<<")";
  out<<"\n";
  int sharp=0;
  for(int z=1;z<16;++z){int v=maxsum(p,C,z);bool s=16*(14*(1<<C)+v)==81*den;sharp+=s;out<<"H_"<<z<<"_max_sum="<<v<<" A3="<<frac(14*(1<<C)+v,den)<<" sharp="<<s<<"\n";}
  out<<"sharp_count="<<sharp<<"\n";
  out.flush();
}
int main(int argc,char**argv){
  if(argc!=2)return 2;
  std::ofstream out(argv[1]);if(!out)return 3;
  for(int a=1;a<16;++a)for(int x=0;x<16;++x)chi[a][x]=__builtin_parity(unsigned(a&x))?-1:1;
  std::mt19937 gen(20260911);
  std::uniform_real_distribution<double> unif(0.0,1.0);
  auto begin=std::chrono::steady_clock::now();
  for(int C:{5,6}){
    Partition bestp{};int best=-1;
    for(int restart=0;restart<200;++restart){
      Partition p;int deg[6]={};bool valid=false;
      while(!valid){std::fill(deg,deg+6,0);for(auto&e:p){e[0]=int(gen()%C);do{e[1]=int(gen()%C);}while(e[1]==e[0]);++deg[e[0]];++deg[e[1]];}valid=true;for(int c=0;c<C;++c)if(!deg[c])valid=false;}
      int cur=maxsum(p,C);
      for(int step=0;step<2000;++step){
        int a=int(gen()%15),b=int(gen()%2),old=p[a][b],other=p[a][1-b],next=int(gen()%C);
        if(next==old||next==other||deg[old]==1)continue;
        p[a][b]=next;--deg[old];++deg[next];
        int trial=maxsum(p,C);
        double temperature=std::max(0.25,12.0*(1.0-double(step)/2000));
        if(trial>=cur||unif(gen)<std::exp(double(trial-cur)/temperature))cur=trial;
        else{p[a][b]=old;++deg[old];--deg[next];}
        if(cur>best){best=cur;bestp=p;}
      }
    }
    if(maxsum(bestp,C)!=best)return 4;
    emit(out,bestp,C,best);
  }
  out<<"evaluations="<<evaluations<<"\nelapsed_seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
  std::cout<<"Completed bounded attainment discovery; exact witnesses saved.\n";
}
