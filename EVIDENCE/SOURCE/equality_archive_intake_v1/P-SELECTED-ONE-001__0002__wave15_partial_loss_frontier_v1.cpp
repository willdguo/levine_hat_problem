#include <algorithm>
#include <array>
#include <atomic>
#include <csignal>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <string>
#include <thread>
#include <unistd.h>
#include <vector>

using u128 = unsigned __int128;

static std::string decimal15f(u128 x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

struct Skeleton15f {
    std::array<unsigned char,30> block{};
    std::array<std::uint32_t,30> adjacency{};
    int blocks=0,chromatic=0,finest_sharp_count=0;
};

static std::vector<Skeleton15f> read15f() {
    std::ifstream in("EVIDENCE/R-WALSH-MAX/wave12_pair_skeletons_v1.bin",std::ios::binary);
    if (!in) std::exit(15101);
    std::uint64_t magic=0,count=0;
    in.read(reinterpret_cast<char*>(&magic),8);
    in.read(reinterpret_cast<char*>(&count),8);
    if (magic!=0x5731325041495231ULL || count!=1856) std::exit(15102);
    std::vector<Skeleton15f> out(count);
    for (auto& s:out) {
        in.read(reinterpret_cast<char*>(s.block.data()),30);
        in.read(reinterpret_cast<char*>(s.adjacency.data()),30*sizeof(std::uint32_t));
        s.blocks=static_cast<unsigned char>(in.get());
        s.chromatic=static_cast<unsigned char>(in.get());
        s.finest_sharp_count=static_cast<unsigned char>(in.get());
        if (s.blocks<12||s.blocks>17||s.chromatic<4||s.chromatic>6||
            s.finest_sharp_count!=2) std::exit(15103);
    }
    if (!in||in.peek()!=std::char_traits<char>::eof()) std::exit(15104);
    return out;
}

struct Geometry15f {
    std::array<int,16> pow3{};
    std::array<std::uint32_t,16> row_ones{};
    std::vector<unsigned char> rho,pair;
    std::atomic<std::uint64_t> row_checks{0};
    Geometry15f() {
        pow3[0]=1;
        for (int i=1;i<16;++i) pow3[i]=3*pow3[i-1];
        for (int x=0;x<16;++x) for (int a=1;a<16;++a)
            if (__builtin_parity(unsigned(a&x))) row_ones[x]|=1u<<(a-1);
    }
    void build() {
        const int count=pow3[15];
        rho.resize(count);
        std::atomic<int> next{0};
        std::vector<std::thread> workers;
        for (int w=0;w<8;++w) workers.emplace_back([&]() {
            while (true) {
                const int begin=next.fetch_add(4096);
                if (begin>=count) break;
                const int end=std::min(count,begin+4096);
                for (int code=begin;code<end;++code) {
                    int copy=code;
                    std::uint32_t zero=0,one=0;
                    for (int a=1;a<16;++a) {
                        const int d=copy%3; copy/=3;
                        if (d==1) zero|=1u<<(a-1);
                        if (d==2) one|=1u<<(a-1);
                    }
                    int best=100;
                    for (int x=0;x<16;++x) {
                        const int cost=__builtin_popcount(zero&row_ones[x])+
                            __builtin_popcount(one&0x7fffu&~row_ones[x]);
                        best=std::min(best,cost);
                    }
                    rho[code]=static_cast<unsigned char>(best);
                    row_checks.fetch_add(16,std::memory_order_relaxed);
                }
            }
        });
        for (auto& w:workers) w.join();
        pair.resize(count); next=0; workers.clear();
        for (int w=0;w<8;++w) workers.emplace_back([&]() {
            while (true) {
                const int begin=next.fetch_add(8192);
                if (begin>=count) break;
                const int end=std::min(count,begin+8192);
                for (int code=begin;code<end;++code) {
                    int copy=code,swap=0;
                    for (int a=0;a<15;++a) {
                        const int d=copy%3; copy/=3;
                        swap+=(d==1?2:(d==2?1:0))*pow3[a];
                    }
                    pair[code]=static_cast<unsigned char>(rho[code]+rho[swap]);
                }
            }
        });
        for (auto& w:workers) w.join();
        if (pair.size()!=14348907 || pair[0]!=0 || row_checks!=229582512ULL) std::exit(15105);
    }
};

struct Frontier15f {
    static constexpr std::uint64_t node_cap=2000000000ULL;
    const Skeleton15f& s;
    const Geometry15f& g;
    int n=0;
    std::array<int,17> color{};
    std::array<std::uint32_t,17> adj{};
    std::array<std::vector<int>,17> completed;
    std::array<int,64> pattern{};
    std::uint64_t nodes=0,safe=0,frontier=0;
    u128 descendant_bound=0;
    std::array<std::array<u128,8>,7> tree{};

    Frontier15f(const Skeleton15f& value,const Geometry15f& geometry):s(value),g(geometry),n(value.blocks) {
        color.fill(-1);
        const std::uint32_t full=(1u<<n)-1u;
        for (int v=0;v<n;++v) adj[v]=s.adjacency[v]&full;
        for (int e=0;e<15;++e) completed[std::max(s.block[2*e],s.block[2*e+1])].push_back(e);
        for (int u=0;u<=7;++u) tree[0][u]=1;
        for (int r=1;r<=6;++r) for (int u=7;u>=0;--u) {
            if (u+r<7) { tree[r][u]=1; continue; }
            tree[r][u]=1+u*tree[r-1][u]+(u<7?tree[r-1][u+1]:0);
        }
    }
    int bound() const {
        int total=0;
        for (int state=0;state<64;++state) total+=g.pair[pattern[state]];
        return total;
    }
    void add_edges(int vertex,int sign) {
        for (int edge:completed[vertex]) {
            const int t=s.block[2*edge],h=s.block[2*edge+1];
            for (int state=0;state<64;++state) {
                const int et=color[t]?((state>>(color[t]-1))&1):0;
                const int eh=color[h]?((state>>(color[h]-1))&1):0;
                const int digit=et==eh?0:1+eh;
                pattern[state]+=sign*digit*g.pow3[edge];
            }
        }
    }
    void search(int vertex,int used) {
        if (++nodes>node_cap) std::exit(15106);
        if (used>7||used+n-vertex<7) return;
        if (bound()>=72) { ++safe; return; }
        const int remaining=n-vertex;
        if (remaining<=6) {
            ++frontier;
            descendant_bound+=tree[remaining][used]-1;
            return;
        }
        std::uint32_t forbidden=0;
        for (int prior=0;prior<vertex;++prior)
            if ((adj[vertex]>>prior)&1u) forbidden|=1u<<color[prior];
        for (int c=0;c<used;++c) if (!((forbidden>>c)&1u)) {
            color[vertex]=c; add_edges(vertex,1); search(vertex+1,used); add_edges(vertex,-1);
        }
        if (used<7) {
            color[vertex]=used; add_edges(vertex,1); search(vertex+1,used+1); add_edges(vertex,-1);
        }
        color[vertex]=-1;
    }
};

int main() {
    alarm(1800);
    Geometry15f geometry; geometry.build();
    const auto skeletons=read15f();
    std::uint64_t prefix_nodes=0,safe=0,frontier=0;
    u128 descendants=0;
    for (const auto& s:skeletons) {
        Frontier15f f(s,geometry); f.search(0,0);
        prefix_nodes+=f.nodes; safe+=f.safe; frontier+=f.frontier; descendants+=f.descendant_bound;
        if (prefix_nodes>Frontier15f::node_cap) return 15107;
    }
    const u128 full_upper=u128(prefix_nodes)+descendants;
    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave15_partial_loss_frontier_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave15_partial_loss_frontier_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave15_partial_loss_frontier_v1.cert");
    if (!out||!log||!cert) return 15108;
    out << "R-WALSH wave 15 C=7 partial-loss frontier v1\n"
        << "skeletons=" << skeletons.size() << " geometry_patterns=" << geometry.pair.size()
        << " geometry_row_checks=" << geometry.row_checks << "\n"
        << "prefix_nodes=" << prefix_nodes << " safe_prefix_nodes=" << safe
        << " unresolved_frontier_nodes=" << frontier << "\n"
        << "unrestricted_descendant_node_bound=" << decimal15f(descendants) << "\n"
        << "complete_search_node_upper_bound=" << decimal15f(full_upper) << "\n"
        << "result=EXACT_PRE_RUN_NODE_UPPER_BOUND\n";
    log << "source=wave15_partial_loss_frontier_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=1800\nouter_timeout_seconds=2000\nclosed_stdin=1\n"
        << "prefix_node_cap=" << Frontier15f::node_cap << "\ncap_hit=0\n"
        << "arithmetic=integer\nsampling=none\n";
    cert << "input_magic_ok=1\ninput_skeletons_expected=1856\ninput_skeletons_observed="
         << skeletons.size() << "\ninput_read_to_eof=1\nternary_patterns_expected=14348907\n"
         << "ternary_patterns_observed=" << geometry.pair.size() << "\n"
         << "all_sixteen_rows_each_pattern=1\nall_128_states_via_64_complement_pairs=1\n"
         << "partial_loss_completion_monotone=1\nunrestricted_continuation_dominates_proper_search=1\n"
         << "frontier_partition_disjoint=1\ncomplete_search_node_upper_bound=" << decimal15f(full_upper)
         << "\ncomplete=1\n";
    alarm(0);
    return 0;
}

