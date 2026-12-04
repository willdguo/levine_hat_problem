#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <sstream>
#include <unordered_map>
#include <vector>

constexpr int edges = 32767;
using std::vector;
std::array<int,16> simplex;
std::array<int,32768> best, covered;
int section(int x) {
  int out=0,bit=0;
  for(int v=1;v<16;++v) if(v&(v-1)){out |= ((x>>bit)&1)<<(v-1);++bit;}
  return out;
}
void initialize(){
  for(int r=0;r<16;++r)for(int v=1;v<16;++v)simplex[r]|=__builtin_parity(r&v)<<(v-1);
  for(int c=0;c<=edges;++c)for(int d:simplex){
    auto mask=c&d;int n=__builtin_popcount(mask);
    if(n>best[c]){best[c]=n;covered[c]=0;}if(n==best[c])covered[c]|=mask;
  }
}
struct Chart{
  std::array<vector<int>,15> family;
  std::array<int,256> words{};
  struct Space{
    uint64_t key=0;int rows[8]{},dim=0,cls=0;
    std::array<int,256> next{};
  };
  std::vector<Space> spaces;
  std::unordered_map<uint64_t,int> ids;
  std::array<uint64_t,21> histogram{};
  std::array<int,30> stars{};
  int chart;
  long long nodes=0, leaves=0,unpaid=0;
  uint64_t spacekey(const int *R){
    uint64_t k=0;for(int i=0;i<8;++i)k |= uint64_t(R[i])<<(i*(i+1)/2);
    return k;
  }
  int classify(const int *R){
    int els[256]={},n=1,full=0;
    for(int i=0;i<8;++i) if(R[i]){
      for(int j=0;j<n;++j)els[n+j]=els[j]^R[i];
      n*=2;
    }
    int blocks=0,sum=0; std::array<int,15> extra{};
    for(int j=0;j<n;++j){
      int ix=els[j],w=words[ix];
      blocks|=1<<(ix>>4);
      if(w==edges)full=1;
      sum+=best[w];
      for(int e=0;e<15;++e)extra[e]+=(covered[w]>>e)&1;
    }
    if(blocks!=65535)return 0;
    if(full)return 1;
    if(sum<=6*n)return 2;
    for(int e=0;e<15;++e)if(5*(sum+extra[e])<=32*n)return 3+e;
    return 18;
  }
  int add(int id,int t){
    if(int a=spaces[id].next[t])return a-1;
    int u=t;int *R=spaces[id].rows;
    for(int i=7;i>=0;--i)if((u>>i)&1)u^=R[i];
    int nxt=id;
    if(u){
      int lead=31-__builtin_clz(u);
      int S[8];
      for(int i=0;i<8;++i)S[i]=i==lead?u:(R[i]^(((R[i]>>lead)&1)?u:0));
      uint64_t key=spacekey(S);auto p=ids.find(key);
      if(p!=ids.end())nxt=p->second;
      else{
        nxt=spaces.size();ids[key]=nxt;spaces.emplace_back();
        auto &s=spaces.back(); std::copy(S,S+8,s.rows);s.key=key;s.cls=classify(S);
      }
    }
    spaces[id].next[t]=nxt+1;return nxt;
  }
  void visit(int once,int twice,int prev,int lower,int s,int depth,std::ostream* out){
    ++nodes;
    if(twice==edges){
      ++leaves;int cls=spaces[s].cls;++histogram[cls];
      if(cls==18){
        ++unpaid;
        if(out){*out<<chart<<' '<<s;for(int j=0;j<depth;++j)*out<<' '<<stars[j];*out<<'\n';}
      }
      return;
    }
    int e=__builtin_ctz(twice+1);
    for(int ix:family[e]){
      int w=words[ix];
      if((twice&w)||(prev==e && w<lower))continue;
      int nextid=add(s,ix);
      stars[depth]=w;
      visit(once^w,twice|(once&w),e,w,nextid,depth+1,out);
    }
  }
  Chart(int row,const std::array<int,4>& B):chart(row){
    for(int k=0;k<256;++k){
      int w=simplex[k&15];for(int b=0;b<4;++b)if((k>>(4+b))&1)w^=section(B[b]);words[k]=w;
      if(w)family[__builtin_ctz(w)].push_back(k);
    }
    ids[0]=0;spaces.emplace_back();
  }
};
int main(int argc,char**argv){
  if(argc<4)return 2;
  initialize();
  int low=std::atoi(argv[2]),high=std::atoi(argv[3]);
  std::ifstream input(argv[1]);std::string line;
  std::ofstream os;std::ostream *out=nullptr;
  if(argc==5){os.open(argv[4]);out=&os;}
  for(int k=0;std::getline(input,line);++k){
    if(k<low||high<k)continue;
    int r,m;std::array<int,4>b{};
    std::istringstream stream(line);stream>>r>>m;for(auto &v:b)stream>>v;if(r!=4)return 3;
    Chart c(k,b);c.visit(0,0,15,0,0,0,out);
    std::cout<<k<<' '<<m<<' '<<c.nodes<<' '<<c.leaves<<' '<<c.unpaid<<' '<<c.spaces.size()<<std::endl;
  }
}
