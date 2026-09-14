#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>

// Exact finite coefficient enumeration for the all-singleton partition.
// Every pair's signed Fourier coefficient has weights 1,2,1 on -1,0,+1.
struct Exact {
  int d, n, rows;
  std::array<std::array<int,16>,15> chi{};
  std::array<int,16> sums{};
  uint64_t numerator=0, weights=0, leaves=0;
  explicit Exact(int rank):d(rank),n((1<<rank)-1),rows(1<<rank) {
    for(int a=1;a<=n;++a) for(int x=0;x<rows;++x)
      chi[a-1][x]=__builtin_parity(unsigned(a&x))?-1:1;
  }
  void enumerate(int a,uint64_t weight) {
    if(a==n) {
      int best=sums[0];
      for(int x=1;x<rows;++x) if(sums[x]>best) best=sums[x];
      numerator+=uint64_t(best)*weight;
      weights+=weight; ++leaves; return;
    }
    for(int x=0;x<rows;++x) sums[x]-=chi[a][x];
    enumerate(a+1,weight);
    for(int x=0;x<rows;++x) sums[x]+=chi[a][x];
    enumerate(a+1,weight*2);
    for(int x=0;x<rows;++x) sums[x]+=chi[a][x];
    enumerate(a+1,weight);
    for(int x=0;x<rows;++x) sums[x]-=chi[a][x];
  }
};
std::string frac(uint64_t a,uint64_t b) {
  auto g=std::gcd(a,b); return std::to_string(a/g)+"/"+std::to_string(b/g);
}
int main(int argc,char**argv) {
  if(argc!=2) return 2;
  std::ofstream out(argv[1]); if(!out) return 3;
  auto start=std::chrono::steady_clock::now();
  Exact r3(3),r4(4); r3.enumerate(0,1); r4.enumerate(0,1);
  const uint64_t p3=uint64_t(1)<<(2*r3.n),p4=uint64_t(1)<<(2*r4.n);
  if(r3.weights!=p3 || r4.weights!=p4) return 4;
  const uint64_t a3=uint64_t(r3.n)*p3+r3.numerator;
  const uint64_t a4=uint64_t(r4.n)*p4+r4.numerator;
  // Scores use denominator 2*4^n. Convert both to denominator 2*p4.
  const uint64_t local_sum=15*a3*(p4/p3);
  const uint64_t global_seven=7*a4;
  if(local_sum<global_seven) return 5;
  const uint64_t loss=local_sum-global_seven;
  out<<"source=singletons_w2_v1.cpp\n";
  out<<"partition=c(a,b)=2*(a-1)+b, a=1..15, b=0..1\n";
  out<<"rank3_leaves="<<r3.leaves<<"\nrank3_weights="<<r3.weights<<"\nrank3_max_numerator="<<r3.numerator<<"\n";
  out<<"rank4_leaves="<<r4.leaves<<"\nrank4_weights="<<r4.weights<<"\nrank4_max_numerator="<<r4.numerator<<"\n";
  out<<"A3_each="<<frac(a3,2*p3)<<"\nA4="<<frac(a4,2*p4)<<"\nE_Delta="<<frac(loss,2*p4)<<"\n";
  out<<"E_Delta_below_21_over_32="<<(loss*32<21*2*p4)<<"\n";
  out<<"D="<<frac(15*(161*(2*p3)-32*a3),32*2*p3)<<"\n";
  out<<"elapsed_seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";
  std::cout<<"Completed exact singleton scores. Output "<<argv[1]<<"\n";
}
