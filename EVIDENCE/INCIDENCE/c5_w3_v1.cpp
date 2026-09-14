#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>

using Edge = std::array<int,2>;
using Partition = std::array<Edge,15>;
constexpr Partition base={{{3,2},{4,3},{1,0},{2,0},{0,3},{3,1},{0,1},{2,3},{4,0},{0,2},{3,0},{3,4},{4,1},{1,2},{1,3}}};
int parity(int x){return __builtin_parity(static_cast<unsigned>(x));}
struct Score { int total=0; std::array<int,32> maximum{}; std::array<std::array<int,16>,32> rows{}; };
Score score(const Partition &p,int z){
  int coefficients[5][16]={};
  for(int a=1;a<=15;++a)if(z==0 || parity(a&z)==0)
    for(int b=0;b<2;++b)for(int x=0;x<16;++x)
      coefficients[p[a-1][b]][x]+=parity(a&x)^b;
  Score s;
  for(int e=1;e<32;++e){
    int c=__builtin_ctz(static_cast<unsigned>(e)), previous=e&(e-1);
    for(int x=0;x<16;++x){s.rows[e][x]=s.rows[previous][x]+coefficients[c][x];s.maximum[e]=std::max(s.maximum[e],s.rows[e][x]);}
    s.total+=s.maximum[e];
  }
  return s;
}
int main(int argc,char **argv){
  if(argc!=4)return 2;
  std::ofstream certificate(argv[1]), orientations(argv[2]), summary(argv[3]);
  if(!certificate||!orientations||!summary)return 3;
  std::array<Score,16> literal;
  certificate<<"Literal endpoints by frequency 1..15; class-bit mask e has bit c for class c.\n";
  for(auto edge:base)certificate<<"("<<edge[0]<<","<<edge[1]<<")";
  certificate<<"\nEvery vector below lists all rows x=0..15; z=0 is global.\n";
  for(int z=0;z<16;++z){
    literal[z]=score(base,z);
    certificate<<"z="<<z<<" total_max="<<literal[z].total<<" denominator=32\n";
    for(int e=0;e<32;++e){
      certificate<<"e="<<e<<" rows=";
      for(int x=0;x<16;++x)certificate<<(x?",":"")<<literal[z].rows[e][x];
      certificate<<" max="<<literal[z].maximum[e]<<" maximizing_rows=";
      bool first=true;for(int x=0;x<16;++x)if(literal[z].rows[e][x]==literal[z].maximum[e]){certificate<<(first?"":",")<<x;first=false;}
      certificate<<"\n";
    }
  }
  int local_total=0;for(int z=1;z<16;++z)local_total+=literal[z].total;
  summary<<"literal_A4_numerator_over32="<<literal[0].total<<"\nliteral_local_numerators_over32=";
  for(int z=1;z<16;++z)summary<<(z==1?"":",")<<literal[z].total;
  summary<<"\nliteral_D_numerator_over32="<<2415-local_total<<"\nliteral_meanDelta_numerator_over32="<<local_total-7*literal[0].total<<"\n";
  certificate<<"Shared-state Delta, with local maxima in z=1..15 order:\n";
  for(int e=0;e<32;++e){int sum=0;certificate<<"e="<<e<<" local_max=";for(int z=1;z<16;++z){certificate<<(z==1?"":",")<<literal[z].maximum[e];sum+=literal[z].maximum[e];}certificate<<" global_max="<<literal[0].maximum[e]<<" Delta="<<sum-7*literal[0].maximum[e]<<"\n";}
  certificate<<"Cut supports; e even fixes class0=0 and represents each cut once. Nonempty zero-xor subsets are exact frequency relations.\n";
  for(int e=0;e<32;e+=2){
    std::vector<int> cut;for(int a=1;a<=15;++a)if(((e>>base[a-1][0])^(e>>base[a-1][1]))&1)cut.push_back(a);
    certificate<<"cut_e="<<e<<" support=";for(unsigned i=0;i<cut.size();++i)certificate<<(i?",":"")<<cut[i];certificate<<" size="<<cut.size();
    if(cut.size()<=5){certificate<<" zero_xor_subsets=";for(int subset=1;subset<(1<<cut.size());++subset){int value=0;for(unsigned i=0;i<cut.size();++i)if((subset>>i)&1)value^=cut[i];if(!value){certificate<<"{";bool first=true;for(unsigned i=0;i<cut.size();++i)if((subset>>i)&1){certificate<<(first?"":",")<<cut[i];first=false;}certificate<<"}";}}}
    certificate<<"\n";
  }
  orientations<<"orientation_mask\tglobal_sum_max\tlocal_sum_max\tsharp_count\n";
  int none_sharp=0,min_deficit=10000,max_global=-1,min_deficit_q=-1,max_global_q=-1;
  std::map<std::tuple<int,int,int>,int> histogram;
  for(int q=0;q<32768;++q){
    Partition p=base;for(int a=0;a<15;++a)if((q>>a)&1)std::swap(p[a][0],p[a][1]);
    int global=score(p,0).total, sum=0, sharp=0;
    for(int z=1;z<16;++z){int local=score(p,z).total;sum+=local;sharp+=(local==162);if(local>162)return 4;}
    orientations<<q<<'\t'<<global<<'\t'<<sum<<'\t'<<sharp<<'\n';
    ++histogram[{global,2415-sum,sharp}];
    if(sharp==0){++none_sharp;if(2415-sum<min_deficit){min_deficit=2415-sum;min_deficit_q=q;}if(global>max_global){max_global=global;max_global_q=q;}}
  }
  summary<<"orientation_count=32768\nnone_sharp_count="<<none_sharp<<"\nnone_sharp_min_D_numerator_over32="<<min_deficit<<"\nnone_sharp_min_D_first_orientation="<<min_deficit_q<<"\nnone_sharp_max_A4_numerator_over32="<<max_global<<"\nnone_sharp_max_A4_first_orientation="<<max_global_q<<"\nhistogram_global_D_sharp_count:\n";
  for(auto item:histogram){auto [global,deficit,sharp]=item.first;summary<<global<<' '<<deficit<<' '<<sharp<<' '<<item.second<<'\n';}
  if(!certificate||!orientations||!summary)return 5;
  std::cout<<"Exact literal reconstruction and all 32768 orientations completed.\n";
}
