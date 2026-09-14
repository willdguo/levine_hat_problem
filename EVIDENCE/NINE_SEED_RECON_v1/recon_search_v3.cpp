#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>

using Count = unsigned __int128;
using Counts = std::array<Count,24>;
using Clock = std::chrono::steady_clock;
static const char* INPUTS[] = {
 "STATEMENT.md e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
 "CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c",
 "CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792"
};
struct Seed { const char* name; int r; std::array<std::array<int,2>,7> edges; };
static const Seed seeds[] = {
 {"M1",5,{{{0,1},{0,1},{0,2},{0,3},{0,4},{3,1},{4,1}}}},
 {"M2",5,{{{0,1},{0,1},{0,2},{0,3},{1,3},{4,3},{2,3}}}},
 {"M3",5,{{{0,1},{0,1},{0,2},{0,3},{3,1},{4,1},{0,4}}}},
 {"M4",5,{{{0,1},{0,1},{2,3},{0,2},{1,2},{1,3},{4,2}}}},
 {"M5",5,{{{0,1},{0,2},{0,3},{0,4},{1,2},{2,4},{3,4}}}},
 {"M6",5,{{{0,1},{0,2},{1,2},{0,3},{1,3},{2,4},{0,4}}}},
 {"N3",6,{{{0,1},{0,2},{0,3},{0,4},{1,4},{2,4},{3,5}}}},
 {"N7",6,{{{0,1},{0,2},{3,5},{0,4},{1,4},{2,4},{0,3}}}},
 {"U",7,{{{0,1},{0,2},{1,2},{0,3},{1,4},{1,5},{0,6}}}}
};
static std::string decimal(Count n) { if(!n) return "0"; std::string s; while(n) {s.push_back(char('0'+n%10)); n/=10;} std::reverse(s.begin(),s.end());return s; }
static Counts cache[24][9];
static bool cached[24][9];
static Counts completions(int C,int k) {
 if(cached[C][k]) return cache[C][k];
 Counts ans{};
 if(!k) ans[C]=1;
 else { auto a=completions(C,k-1),b=completions(C+1,k-1),c=completions(C+2,k-1);
  for(int j=0;j<24;j++) ans[j]=Count(C*(C-1))*a[j]+Count(2*C)*b[j]+c[j]; }
 cached[C][k]=true;return cache[C][k]=ans;
}
static Clock::time_point deadline;
static bool stopped=false,failed=false;
static std::array<std::array<int,2>,15> edges;
static Counts discharged{},unresolved{},bad{};
static uint64_t nodes=0,scorings=0,assignments=0;
static std::array<uint64_t,9> levels{},prunings{};
static bool expired() { return Clock::now()>=deadline; }

// Returns -1 on timeout, 0 when the exact partial expected frustration
// is below 9/16, and 1 when it is at least 9/16.
static int bound(int N,int C) {
 ++scorings;
 int contribution[23][16]{};
 for(int a=1;a<=N;a++) for(int x=0;x<16;x++) {
  int parity=__builtin_parity(unsigned(a&x));
  contribution[edges[a-1][0]][x]+=parity;
  contribution[edges[a-1][1]][x]+=1-parity;
 }
 const uint32_t half=uint32_t(1)<<(C-1);
 int scores[16]{};
 int64_t sumrange=0;
 uint32_t oldgray=0;
 for(uint32_t i=0;i<half;i++) {
  if((i&4095U)==0 && expired()) return -1;
  if(i) {uint32_t gray=i^(i>>1),difference=oldgray^gray; int bit=__builtin_ctz(difference); int sign=(gray&difference)?1:-1;
   for(int x=0;x<16;x++) scores[x]+=sign*contribution[bit][x]; oldgray=gray;}
  int mn=scores[0],mx=scores[0];
  for(int x=1;x<16;x++){mn=std::min(mn,scores[x]);mx=std::max(mx,scores[x]);}
  sumrange+=mx-mn;
 }
 assignments+=half;
 // E frustration = N/4 - sumrange/(2*half).
 return 8*sumrange <= int64_t(4*N-9)*half;
}
static void credit(Counts& dest,int C,int k,int weight) {auto v=completions(C,k);for(int j=0;j<24;j++)dest[j]+=Count(weight)*v[j];}
static void visit(int depth,int C,int weight) {
 ++nodes; ++levels[depth];
 if(stopped || expired()) {stopped=true;credit(unresolved,C,8-depth,weight);return;}
 // Before three outside frequency pairs, the pruning test is omitted;
 // this affects work only, never completeness.
 if(depth>=3) {
  int outcome=bound(7+depth,C);
  if(outcome<0){stopped=true;credit(unresolved,C,8-depth,weight);return;}
  if(outcome==1){++prunings[depth];credit(discharged,C,8-depth,weight);return;}
  if(depth==8) { failed=true;credit(bad,C,0,weight);
   std::cout<<"BAD_LEAF C="<<C<<" edges=";for(auto p:edges)std::cout<<p[0]<<","<<p[1]<<";";std::cout<<"\n";
   return;
  }
 }
 for(int u=0;u<=C;u++) {
  int C1=C+(u==C);
  for(int v=0;v<=C1;v++) {
   if(u==v)continue;
   // At the first outside pair, interchange endpoints simultaneously
   // at all outside frequencies using x_4 -> x_4+1. Two distinct new
   // class names are canonicalized back to their first occurrence.
   if(depth==0 && u>v) continue;
   int factor=(depth==0 && !(u==C && v==C+1))?2:1;
   edges[7+depth]={u,v};
   visit(depth+1,C1+(v==C1),weight*factor);
  }
 }
}
int main(int argc,char**argv) {
 if(argc!=3) {std::cerr<<"usage: binary seed-name seconds\n";return 2;}
 const Seed* seed=nullptr;for(const auto& s:seeds)if(s.name==std::string(argv[1]))seed=&s;
 if(!seed){std::cerr<<"unknown seed\n";return 2;}
 int seconds=std::stoi(argv[2]);if(seconds<1||seconds>180){std::cerr<<"invalid bounded runtime\n";return 2;}
 for(auto s:INPUTS)std::cout<<"INPUT "<<s<<"\n";
 std::cout<<"SEED "<<seed->name<<" seconds="<<seconds<<std::endl;
 for(int a=0;a<7;a++)edges[a]=seed->edges[a];
 deadline=Clock::now()+std::chrono::seconds(seconds);
 visit(0,seed->r,1);
 auto total=completions(seed->r,8);
 bool countsok=true;
 for(int C=seed->r;C<=seed->r+16;C++){
  bool ok=total[C]==discharged[C]+unresolved[C]+bad[C];countsok &=ok;
  std::cout<<"C "<<C<<" total="<<decimal(total[C])<<" discharged="<<decimal(discharged[C])<<" unresolved="<<decimal(unresolved[C])<<" bad="<<decimal(bad[C])<<" accounting="<<(ok?"PASS":"FAIL")<<"\n";
 }
 std::cout<<"nodes="<<nodes<<" scorings="<<scorings<<" assignments="<<assignments<<"\n";
 for(int d=0;d<=8;d++)std::cout<<"depth="<<d<<" visited="<<levels[d]<<" pruned="<<prunings[d]<<"\n";
 std::cout<<"STATUS "<<(!countsok?"ACCOUNTING_FAILURE":failed?"BAD_LEAF":stopped?"INCOMPLETE":"COMPLETE_BOUND")<<std::endl;
 return !countsok?3:failed?4:stopped?5:0;
}
