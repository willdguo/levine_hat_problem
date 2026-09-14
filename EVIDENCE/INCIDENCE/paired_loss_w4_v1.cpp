#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <algorithm>

// Exhaust every signed support u in {-1,0,1}^15. F(x)=sum u_a(-1)^(a.x).
// No partition is enumerated; this tests a necessary graph-free paired-loss lemma.
std::array<int,16> F{};
std::array<int,16> U{};
int chi[16][16];
bool nonaffine[32768];
std::uint64_t leaves=0, nonaffine_leaves=0;
std::array<std::uint64_t,226> hist{};
int best=10000; std::array<int,16> bestU{}, bestF{};

void visit(int a, unsigned support) {
  if(a==16) {
    ++leaves;
    if(!nonaffine[support]) return;
    ++nonaffine_leaves;
    int low=*std::min_element(F.begin(),F.end());
    int high=*std::max_element(F.begin(),F.end());
    int local_range_sum_times_two=0;
    for(int z=1;z<16;++z) {
      int lo=100,hi=-100;
      for(int x=0;x<16;++x) if(x<(x^z)) {
        int s=F[x]+F[x^z]; lo=std::min(lo,s);hi=std::max(hi,s);
      }
      local_range_sum_times_two+=hi-lo;
    }
    // F_H=(F(x)+F(x+z))/2 and selected-score range=range(F)/2.
    int numerator=local_range_sum_times_two-14*(high-low);
    if(numerator<0 || numerator%4 || numerator/4>=int(hist.size())) {
      std::cerr << "BAD arithmetic at support " << support << "\n"; std::exit(2);
    }
    int paired=numerator/4; ++hist[paired];
    if(paired<best) {best=paired;bestU=U;bestF=F;}
    return;
  }
  U[a]=0;visit(a+1,support);
  U[a]=1;for(int x=0;x<16;++x)F[x]+=chi[a][x];visit(a+1,support|(1u<<(a-1)));
  U[a]=-1;for(int x=0;x<16;++x)F[x]-=2*chi[a][x];visit(a+1,support|(1u<<(a-1)));
  for(int x=0;x<16;++x)F[x]+=chi[a][x];U[a]=0;
}
int main(int argc,char**argv) {
 if(argc!=2) return 3;
 for(int a=1;a<16;++a)for(int x=0;x<16;++x)chi[a][x]=(__builtin_parity(unsigned(a&x))?-1:1);
 unsigned Q[16]{};
 for(int z=1;z<16;++z)for(int a=1;a<16;++a)if(__builtin_parity(unsigned(a&z)))Q[z]|=1u<<(a-1);
 for(unsigned s=0;s<32768;++s) {
   nonaffine[s]=true;
   for(int z=1;z<16;++z)if((s&~Q[z])==0)nonaffine[s]=false;
 }
 visit(1,0);
 std::ofstream out(argv[1]);
 out<<"leaves "<<leaves<<"\nnonaffine_leaves "<<nonaffine_leaves<<"\nminimum_paired_loss "<<best<<"\nu";
 for(int a=1;a<16;++a)out<<' '<<bestU[a];out<<"\nF";for(int v:bestF)out<<' '<<v;out<<"\nhistogram\n";
 for(unsigned p=0;p<hist.size();++p)if(hist[p])out<<p<<' '<<hist[p]<<'\n';
 out.close();
 std::cout<<"leaves="<<leaves<<" nonaffine="<<nonaffine_leaves<<" minimum="<<best<<"\n";
 return leaves==14348907?0:4;
}
