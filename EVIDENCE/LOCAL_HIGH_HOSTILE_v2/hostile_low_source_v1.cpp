#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>

// Exact finite classifier. Frequency edge i has actual label i+1.
// No random choices, floating-point score comparisons, hashes for isomorphism,
// frequency relabellings, or endpoint-orientation heuristics are used.
using Edge = std::pair<int,int>;
std::array<Edge,7> edges;
std::vector<Edge> births;
std::array<int,128> r0;
std::array<int,8> evaluation;
std::array<std::uint64_t,15> raw_by_C{}, beta_by_C{}, graphs_by_C{}, pass_by_C{};
std::uint64_t evaluated=0, records=0, naive_checks=0;
std::map<std::string,std::uint64_t> score_histogram, graph_ck, record_ck, pass_ck, evaluated_ck;
std::ofstream witnesses;

int parity(int x) { return __builtin_parity((unsigned)x); }
int bits(int x) { return __builtin_popcount((unsigned)x); }

struct Dsu {
  int p[14];
  Dsu(){ std::iota(p,p+14,0); }
  int root(int a){ return p[a]==a ? a : p[a]=root(p[a]); }
  void join(int a,int b){ a=root(a); b=root(b); if(a!=b) p[b]=a; }
};

void init_ranges(){
  for(int x=0;x<8;++x){
    evaluation[x]=0;
    for(int a=1;a<=7;++a) evaluation[x] |= parity(a&x)<<(a-1);
  }
  // For every crossing set, enumerate every endpoint-constant assignment and
  // all eight rows. Internal selected edges add a row-independent integer.
  for(int mask=0;mask<128;++mask){
    r0[mask]=0;
    for(int s=mask;;s=(s-1)&mask){
      int lo=8,hi=-1;
      for(int x=0;x<8;++x){
        int v=bits((s^evaluation[x])&mask);
        lo=std::min(lo,v); hi=std::max(hi,v);
      }
      r0[mask]=std::max(r0[mask],hi-lo);
      if(s==0) break;
    }
  }
}

bool canonical_graph(){
  // First-incident frequency determines every vertex name, except that two
  // vertices born at the same edge can be exchanged. Test all such exchanges
  // by full lexicographic equality/order of the seven unordered edge pairs.
  for(int s=1;s<(1<<(int)births.size());++s){
    int perm[14]; std::iota(perm,perm+14,0);
    for(int j=0;j<(int)births.size();++j) if(s&(1<<j))
      std::swap(perm[births[j].first],perm[births[j].second]);
    for(int i=0;i<7;++i){
      int u=perm[edges[i].first],v=perm[edges[i].second];
      if(u>v) std::swap(u,v);
      Edge changed{u,v};
      if(changed<edges[i]) return false;
      if(changed>edges[i]) break;
    }
  }
  return true;
}

std::vector<int> span(const std::vector<int>& generators){
  std::vector<int> out{0};
  for(int g:generators){
    if(std::find(out.begin(),out.end(),g)!=out.end()) continue;
    int n=(int)out.size();
    for(int i=0;i<n;++i) out.push_back(out[i]^g);
  }
  std::sort(out.begin(),out.end());
  return out;
}

std::vector<int> independent_basis(const std::vector<int>& generators){
  std::vector<int> out, current{0};
  for(int g:generators){
    if(std::find(current.begin(),current.end(),g)!=current.end()) continue;
    out.push_back(g);
    int n=(int)current.size();
    for(int i=0;i<n;++i) current.push_back(current[i]^g);
  }
  return out;
}

std::array<int,14> tokens_for(int q){
  std::array<int,14> tokens{};
  for(int i=0;i<7;++i){
    tokens[2*i]=((q>>i)&1)?edges[i].second:edges[i].first;
    tokens[2*i+1]=((q>>i)&1)?edges[i].first:edges[i].second;
  }
  return tokens;
}

int score_numerator(int C,int q){
  auto tokens=tokens_for(q);
  assert(C>=2 && C<=14);
  int weight[14][8]={};
  for(int a=1;a<=7;++a) for(int x=0;x<8;++x){
    // Exactly b=1+(a dot x) has affine value one.
    int b=1^parity(a&x);
    ++weight[tokens[2*(a-1)+b]][x];
  }
  int dp[16384][8]={};
  int result=0;
  for(int s=1;s<(1<<C);++s){
    int v=__builtin_ctz((unsigned)s), prev=s&(s-1), best=0;
    for(int x=0;x<8;++x){
      dp[s][x]=dp[prev][x]+weight[v][x];
      best=std::max(best,dp[s][x]);
    }
    result+=best;
  }
  return result;
}

int naive_numerator(int C,int q){
  auto tokens=tokens_for(q);
  int result=0;
  for(int s=0;s<(1<<C);++s){
    int best=0;
    for(int x=0;x<8;++x){
      int val=0;
      for(int a=1;a<=7;++a) for(int b=0;b<2;++b)
        val+=((s>>tokens[2*(a-1)+b])&1)*(parity(a&x)^b);
      best=std::max(best,val);
    }
    result+=best;
  }
  return result;
}

template<class V> void json_array(std::ostream& os,const V& values){
  os<<'[';
  bool first=true;
  for(auto v:values){ if(!first)os<<','; first=false; os<<v; }
  os<<']';
}

void emit_record(int C,int k,int q,int numerator,const std::vector<int>& basis){
  assert(naive_numerator(C,q)==numerator); ++naive_checks;
  auto tokens=tokens_for(q);
  int divisor=std::gcd(numerator,1<<C);
  std::string value=std::to_string(numerator/divisor)+"/"+std::to_string((1<<C)/divisor);
  ++score_histogram[value];
  ++record_ck[std::to_string(C)+","+std::to_string(k)];
  ++records;
  witnesses<<"{\"record\":"<<records<<",\"C\":"<<C<<",\"k\":"<<k
           <<",\"beta\":"<<(7-C+k)<<",\"q\":"<<q<<",\"numerator\":"<<numerator
           <<",\"denominator\":"<<(1<<C)<<",\"group_basis\":";
  json_array(witnesses,basis);
  witnesses<<",\"unordered_edges\":[";
  for(int i=0;i<7;++i){if(i)witnesses<<','; witnesses<<'['<<edges[i].first<<','<<edges[i].second<<']';}
  witnesses<<"],\"tokens\":"; json_array(witnesses,tokens);
  witnesses<<",\"line_overlaps\":[";
  bool first=true;
  for(int a=1;a<=7;++a) for(int b=a+1;b<=7;++b){
    int c=a^b; if(c<=b)continue;
    if(!first)witnesses<<','; first=false;
    witnesses<<"{\"frequencies\":["<<a<<','<<b<<','<<c<<"],\"classes\":[";
    int frequencies[3]={a,b,c};
    bool f=true;
    for(int d:frequencies)for(int z=0;z<2;++z){if(!f)witnesses<<',';f=false;witnesses<<tokens[2*(d-1)+z];}
    witnesses<<"]}";
  }
  witnesses<<"]}\n";
}

void leaf(int C){
  ++raw_by_C[C];
  Dsu dsu;
  for(auto e:edges)dsu.join(e.first,e.second);
  std::vector<int> roots;
  for(int v=0;v<C;++v) if(dsu.root(v)==v)roots.push_back(v);
  int k=(int)roots.size();
  assert(7-C+k>=0);
  if(7-C+k>2)return;
  ++beta_by_C[C];
  if(!canonical_graph())return;
  ++graphs_by_C[C];
  ++graph_ck[std::to_string(C)+","+std::to_string(k)];

  std::vector<int> free_vertices;
  for(int v=0;v<C;++v) if(dsu.root(v)!=v)free_vertices.push_back(v);
  assert((int)free_vertices.size()==C-k && C-k>=5 && C-k<=7);
  int range_sum=0;
  for(int t=0;t<(1<<(C-k));++t){
    int s=0, cut=0;
    for(int j=0;j<C-k;++j)if(t&(1<<j))s|=1<<free_vertices[j];
    for(int i=0;i<7;++i)if(((s>>edges[i].first)^(s>>edges[i].second))&1)cut|=1<<i;
    range_sum+=r0[cut];
  }
  // A3 = 7/2 + E(range)/2. A bound at most 5 is an exact exclusion.
  if(range_sum<=3*(1<<(C-k)))return;
  ++pass_by_C[C];
  ++pass_ck[std::to_string(C)+","+std::to_string(k)];

  std::vector<int> generators{evaluation[1],evaluation[2],evaluation[4]};
  for(int r:roots){
    int mask=0;
    for(int i=0;i<7;++i)if(dsu.root(edges[i].first)==r)mask|=1<<i;
    generators.push_back(mask);
  }
  auto basis=independent_basis(generators), group=span(basis);
  assert(group.size()>=16 && group.size()<=128);
  for(int q=0;q<128;++q){
    bool minimal=true;
    for(int g:group)if((q^g)<q){minimal=false;break;}
    if(!minimal)continue;
    ++evaluated;
    ++evaluated_ck[std::to_string(C)+","+std::to_string(k)];
    int numerator=score_numerator(C,q);
    if(numerator>5*(1<<C))emit_record(C,k,q,numerator,basis);
  }
}

void recurse(int depth,int C){
  if(depth==7){leaf(C);return;}
  for(int u=0;u<C;++u)for(int v=u+1;v<C;++v){
    edges[depth]={u,v}; recurse(depth+1,C);
  }
  if(C<14)for(int u=0;u<C;++u){
    edges[depth]={u,C}; recurse(depth+1,C+1);
  }
  if(C+2<=14){
    edges[depth]={C,C+1}; births.push_back({C,C+1});
    recurse(depth+1,C+2); births.pop_back();
  }
}

template<class M> void json_map(std::ostream& os,const M& m){
  os<<'{';bool first=true;
  for(auto p:m){if(!first)os<<',';first=false;os<<'"'<<p.first<<"\":"<<p.second;}
  os<<'}';
}

int main(int argc,char**argv){
  if(argc!=3){std::cerr<<"usage: classifier WITNESSES_JSONL SUMMARY_JSON\n";return 2;}
  witnesses.open(argv[1]); if(!witnesses)return 3;
  init_ranges();
  recurse(0,0);
  const std::array<std::uint64_t,15> expected{0,0,1,728,27265,210414,587893,764256,534298,217980,54348,8400,791,42,1};
  assert(raw_by_C==expected);
  assert(records==naive_checks);
  witnesses.close(); if(!witnesses)return 4;
  std::ofstream out(argv[2]); if(!out)return 5;
  out<<"{\"status\":\"complete\",\"raw_by_C\":";json_array(out,raw_by_C);
  out<<",\"low_beta_raw_by_C\":";json_array(out,beta_by_C);
  out<<",\"canonical_graphs_by_C\":";json_array(out,graphs_by_C);
  out<<",\"upper_bound_pass_by_C\":";json_array(out,pass_by_C);
  out<<",\"r0_by_frequency_mask\":";json_array(out,r0);
  out<<",\"canonical_graph_counts_C_k\":";json_map(out,graph_ck);
  out<<",\"upper_bound_pass_counts_C_k\":";json_map(out,pass_ck);
  out<<",\"evaluated_counts_C_k\":";json_map(out,evaluated_ck);
  out<<",\"record_counts_C_k\":";json_map(out,record_ck);
  out<<",\"score_histogram_records\":";json_map(out,score_histogram);
  out<<",\"orientation_representatives_evaluated\":"<<evaluated
     <<",\"records\":"<<records<<",\"naive_witness_rechecks\":"<<naive_checks<<"}\n";
  out.close(); if(!out)return 6;
  std::cout<<"COMPLETE records="<<records<<" evaluated="<<evaluated<<"\n";
  return 0;
}
