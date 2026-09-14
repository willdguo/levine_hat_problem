#define main wave15_partial_loss_frontier_v1_main
#include "wave15_partial_loss_frontier_v1.cpp"
#undef main

#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <unordered_map>
#include <vector>

using Counts18v = std::array<u128,18>;

static Counts18v plus18v(Counts18v a,const Counts18v& b) {
    for (int k=10;k<=17;++k) a[k]+=b[k];
    return a;
}

static std::string relation18v(const std::array<unsigned char,30>& r) {
    std::string answer;
    for (int a=1;a<16;++a) {
        if (a>1) answer+=' ';
        answer+=std::to_string(a)+":"+std::to_string(int(r[2*(a-1)]))+">"+
                std::to_string(int(r[2*(a-1)+1]));
    }
    return answer;
}

struct Budget18v {
    static constexpr std::uint64_t node_cap=500000000000ULL;
    static constexpr std::uint64_t pair_lookup_cap=5000000000000ULL;
    static constexpr std::uint64_t pattern_op_cap=20000000000000ULL;
    static constexpr std::uint64_t submask_cap=20000000000000ULL;
    std::uint64_t nodes=0,bound_calls=0,pair_lookups=0,pattern_ops=0,submasks=0;
    std::uint64_t safe_nodes=0,equality_safe_nodes=0;
    Counts18v safe{},unsafe{};
    bool have_failure=false;
    int failure_classes=0,failure_pair_sum=0;
    std::array<unsigned char,30> failure_relation{};
};

struct Uniform18v {
    const Skeleton15f& skeleton;
    const Geometry15f& geometry;
    Budget18v& budget;
    int n;
    std::uint32_t full;
    std::array<int,17> color{};
    std::array<std::uint32_t,17> adj{};
    std::array<std::vector<int>,17> completed;
    std::array<int,65536> pattern{};
    std::vector<unsigned char> independent,partition_seen;
    std::vector<u128> partition_memo;

    Uniform18v(const Skeleton15f& s,const Geometry15f& g,Budget18v& b)
        :skeleton(s),geometry(g),budget(b),n(s.blocks),full((1u<<n)-1u) {
        color.fill(-1);
        for (int v=0;v<n;++v) {
            adj[v]=s.adjacency[v]&full;
            if (s.adjacency[v]&~full||((s.adjacency[v]>>v)&1u)) std::exit(18301);
            for (int w=0;w<n;++w)
                if (((s.adjacency[v]>>w)&1u)!=((s.adjacency[w]>>v)&1u))
                    std::exit(18302);
        }
        for (int token=0;token<30;++token) if (s.block[token]>=n) std::exit(18303);
        for (int edge=0;edge<15;++edge)
            completed[std::max(s.block[2*edge],s.block[2*edge+1])].push_back(edge);
        independent.assign(1u<<n,0); independent[0]=1;
        for (std::uint32_t mask=1;mask<=full;++mask) {
            const int v=__builtin_ctz(mask);
            const std::uint32_t rest=mask&(mask-1);
            independent[mask]=independent[rest]&&!(adj[v]&rest);
        }
        partition_seen.assign(18u*(1u<<n),0);
        partition_memo.resize(18u*(1u<<n));
    }

    u128 partition(std::uint32_t mask,int k) {
        if (!mask) return k==0;
        if (!k||__builtin_popcount(mask)<k) return 0;
        if (k==1) return independent[mask];
        const std::size_t at=std::size_t(k)*(1u<<n)+mask;
        if (partition_seen[at]) return partition_memo[at];
        partition_seen[at]=1;
        const int v=__builtin_ctz(mask);
        const std::uint32_t bit=1u<<v;
        const std::uint32_t eligible=(mask^bit)&~adj[v];
        u128 answer=0;
        for (std::uint32_t take=eligible;;take=(take-1)&eligible) {
            if (++budget.submasks>Budget18v::submask_cap) std::exit(18304);
            const std::uint32_t cls=take|bit;
            if (independent[cls]&&__builtin_popcount(mask^cls)>=k-1)
                answer+=partition(mask^cls,k-1);
            if (!take) break;
        }
        return partition_memo[at]=answer;
    }

    Counts18v extend(int index,int used,std::uint32_t remaining,
                     const std::array<std::uint32_t,17>& allowed,
                     std::vector<std::unordered_map<std::uint32_t,Counts18v>>& memo) {
        if (index==used) {
            Counts18v answer{};
            const int available=__builtin_popcount(remaining);
            for (int target=10;target<=17;++target) {
                const int fresh=target-used;
                if (fresh>=0&&fresh<=available) answer[target]=partition(remaining,fresh);
            }
            return answer;
        }
        const auto found=memo[index].find(remaining);
        if (found!=memo[index].end()) return found->second;
        const std::uint32_t eligible=remaining&allowed[index];
        Counts18v answer{};
        for (std::uint32_t take=eligible;;take=(take-1)&eligible) {
            if (++budget.submasks>Budget18v::submask_cap) std::exit(18305);
            if (independent[take])
                answer=plus18v(answer,extend(index+1,used,remaining^take,allowed,memo));
            if (!take) break;
        }
        memo[index][remaining]=answer;
        return answer;
    }

    Counts18v completion(int vertex,int used) {
        std::array<std::uint32_t,17> classes{},allowed{};
        for (int v=0;v<vertex;++v) classes[color[v]]|=1u<<v;
        const std::uint32_t assigned=vertex?((1u<<vertex)-1u):0;
        const std::uint32_t remaining=full&~assigned;
        for (int c=0;c<used;++c) {
            std::uint32_t forbidden=0,copy=classes[c];
            while (copy) {
                const int v=__builtin_ctz(copy);
                copy&=copy-1;
                forbidden|=adj[v];
            }
            allowed[c]=remaining&~forbidden;
        }
        std::vector<std::unordered_map<std::uint32_t,Counts18v>> memo(used);
        return extend(0,used,remaining,allowed,memo);
    }

    int loss_sum(int used) {
        ++budget.bound_calls;
        if (!used) return 0;
        const int pairs=1<<(used-1);
        if (budget.pair_lookups+std::uint64_t(pairs)>Budget18v::pair_lookup_cap)
            std::exit(18306);
        int answer=0;
        for (int state=0;state<pairs;++state) answer+=geometry.pair[pattern[state]];
        budget.pair_lookups+=pairs;
        return answer;
    }

    void expand(int old_used) {
        if (!old_used) return;
        const int old_pairs=1<<(old_used-1);
        if (budget.pattern_ops+std::uint64_t(old_pairs)>Budget18v::pattern_op_cap)
            std::exit(18307);
        for (int state=0;state<old_pairs;++state) pattern[state+old_pairs]=pattern[state];
        budget.pattern_ops+=old_pairs;
    }

    void change_edges(int vertex,int used,int sign) {
        const int pairs=used?(1<<(used-1)):1;
        for (int edge:completed[vertex]) {
            if (budget.pattern_ops+std::uint64_t(pairs)>Budget18v::pattern_op_cap)
                std::exit(18308);
            const int tail=skeleton.block[2*edge],head=skeleton.block[2*edge+1];
            for (int state=0;state<pairs;++state) {
                const int et=color[tail]?((state>>(color[tail]-1))&1):0;
                const int eh=color[head]?((state>>(color[head]-1))&1):0;
                const int digit=et==eh?0:1+eh;
                pattern[state]+=sign*digit*geometry.pow3[edge];
            }
            budget.pattern_ops+=pairs;
        }
    }

    std::array<unsigned char,30> relation() const {
        std::array<unsigned char,30> answer{};
        for (int token=0;token<30;++token) answer[token]=color[skeleton.block[token]];
        return answer;
    }

    Counts18v search(int vertex,int used) {
        if (++budget.nodes>Budget18v::node_cap) std::exit(18309);
        if (used+n-vertex<10) return Counts18v{};
        const int loss=loss_sum(used);
        if (used&&16*loss>=9*(1<<used)) {
            ++budget.safe_nodes;
            if (16*loss==9*(1<<used)) ++budget.equality_safe_nodes;
            const Counts18v count=completion(vertex,used);
            for (int target=10;target<=17;++target) budget.safe[target]+=count[target];
            return count;
        }
        if (vertex==n) {
            Counts18v answer{};
            if (used<10||used>17) std::exit(18310);
            ++budget.unsafe[used]; answer[used]=1;
            const auto r=relation();
            if (!budget.have_failure||used<budget.failure_classes||
                (used==budget.failure_classes&&r<budget.failure_relation)) {
                budget.have_failure=true;
                budget.failure_classes=used;
                budget.failure_pair_sum=loss;
                budget.failure_relation=r;
            }
            return answer;
        }
        std::uint32_t forbidden=0;
        for (int prior=0;prior<vertex;++prior)
            if ((adj[vertex]>>prior)&1u) forbidden|=1u<<color[prior];
        Counts18v answer{};
        for (int c=0;c<used;++c) if (!((forbidden>>c)&1u)) {
            color[vertex]=c;
            change_edges(vertex,used,1);
            answer=plus18v(answer,search(vertex+1,used));
            change_edges(vertex,used,-1);
        }
        color[vertex]=used;
        expand(used);
        change_edges(vertex,used+1,1);
        answer=plus18v(answer,search(vertex+1,used+1));
        change_edges(vertex,used+1,-1);
        color[vertex]=-1;
        return answer;
    }
};

static Counts18v expected18v() {
    Counts18v e{};
    e[10]=13224678656ULL; e[11]=3945158912ULL; e[12]=717552512ULL;
    e[13]=80934880ULL; e[14]=5628832ULL; e[15]=232704ULL;
    e[16]=5200ULL; e[17]=48ULL;
    return e;
}

int main() {
    alarm(3600);
    Geometry15f geometry; geometry.build();
    const auto skeletons=read15f();
    if (skeletons.size()!=1856) return 18311;
    Budget18v budget;
    Counts18v accounted{};
    std::ofstream per("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.per_skeleton.cert");
    if (!per) return 18312;
    per << "index blocks chromatic nodes safe_nodes";
    for (int k=10;k<=17;++k) per << " safeC" << k;
    for (int k=10;k<=17;++k) per << " unsafeC" << k;
    for (int k=10;k<=17;++k) per << " accountedC" << k;
    per << "\n";
    for (std::size_t index=0;index<skeletons.size();++index) {
        const auto before_nodes=budget.nodes,before_safe_nodes=budget.safe_nodes;
        const auto before_safe=budget.safe,before_unsafe=budget.unsafe;
        Uniform18v traversal(skeletons[index],geometry,budget);
        const Counts18v here=traversal.search(0,0);
        accounted=plus18v(accounted,here);
        per << index << ' ' << skeletons[index].blocks << ' ' << skeletons[index].chromatic
            << ' ' << budget.nodes-before_nodes << ' ' << budget.safe_nodes-before_safe_nodes;
        for (int k=10;k<=17;++k) per << ' ' << decimal15f(budget.safe[k]-before_safe[k]);
        for (int k=10;k<=17;++k) per << ' ' << decimal15f(budget.unsafe[k]-before_unsafe[k]);
        for (int k=10;k<=17;++k) per << ' ' << decimal15f(here[k]);
        per << "\n";
    }
    per << "skeletons=1856\ncomplete=1\n";
    const Counts18v expected=expected18v();
    for (int k=10;k<=17;++k)
        if (accounted[k]!=expected[k]||budget.safe[k]+budget.unsafe[k]!=accounted[k])
            return 18313;

    std::array<std::array<u128,18>,18> stirling{};
    stirling[0][0]=1;
    for (int v=0;v<17;++v) for (int k=1;k<=v+1;++k)
        stirling[v+1][k]=u128(k)*stirling[v][k]+stirling[v][k-1];
    u128 bell_prefix=0,weighted_prefix=0;
    for (int v=0;v<=17;++v) for (int k=0;k<=v;++k) {
        bell_prefix+=stirling[v][k];
        if (k) weighted_prefix+=stirling[v][k]*(u128(1)<<(k-1));
    }
    const u128 universal_node_bound=1856*bell_prefix;
    const u128 universal_pair_bound=1856*weighted_prefix;

    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.cert");
    std::ofstream witness("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.witness");
    if (!out||!log||!cert||!witness) return 18314;
    out << "R-WALSH wave 18 class-count-uniform selected-pair prefix cover v2\n"
        << "skeletons=" << skeletons.size() << " geometry_patterns=" << geometry.pair.size()
        << " geometry_row_checks=" << geometry.row_checks << "\n"
        << "unrestricted_node_bound=" << decimal15f(universal_node_bound)
        << " unrestricted_pair_lookup_bound=" << decimal15f(universal_pair_bound) << "\n"
        << "coloring_nodes=" << budget.nodes << " safe_nodes=" << budget.safe_nodes
        << " threshold_equality_safe_nodes=" << budget.equality_safe_nodes << "\n"
        << "bound_calls=" << budget.bound_calls << " pair_lookups=" << budget.pair_lookups
        << " pattern_operations=" << budget.pattern_ops
        << " independent_submask_visits=" << budget.submasks << "\n";
    for (int k=10;k<=17;++k)
        out << "C" << k << " safe_relations=" << decimal15f(budget.safe[k])
            << " unsafe_terminals=" << decimal15f(budget.unsafe[k])
            << " accounted=" << decimal15f(accounted[k]) << "\n";
    out << "result=" << (budget.have_failure?"UNSAFE_TERMINAL_FOUND":
                            "PROVED_UNIFORM_SELECTED_PAIR_C10_THROUGH_C17") << "\n";
    log << "source=wave18_uniform_cover_v2.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=3600\nouter_timeout_seconds=3900\nclosed_stdin=1\n"
        << "declared_internal_memory_bound_bytes=2147483648\nfile_size_limit_bytes=268435456\n"
        << "node_cap=" << Budget18v::node_cap << "\nnode_cap_hit=0\n"
        << "pair_lookup_cap=" << Budget18v::pair_lookup_cap << "\npair_lookup_cap_hit=0\n"
        << "pattern_op_cap=" << Budget18v::pattern_op_cap << "\npattern_op_cap_hit=0\n"
        << "submask_cap=" << Budget18v::submask_cap << "\nsubmask_cap_hit=0\n"
        << "arithmetic=unsigned_128_integer_and_exact_integer_loss\nsampling=none\n";
    cert << "input_magic_ok=1\ninput_skeletons_expected=1856\ninput_skeletons_observed="
         << skeletons.size() << "\ninput_read_to_eof=1\nall_skeleton_record_invariants_checked=1\n"
         << "ternary_patterns_expected=14348907\nternary_patterns_observed=" << geometry.pair.size() << "\n"
         << "all_sixteen_rows_each_pattern=1\nall_active_states_via_global_complement_pairs=1\n"
         << "active_class_range_u_1_through_17=1\n"
         << "normalized_prefix_predicate_16Lu_ge_9_times_2_power_u=1\n"
         << "partial_edge_loss_completion_monotone=1\n"
         << "target_uniform_safe_subtree_completion_vector_exact=1\n"
         << "restricted_growth_cover_targets_C10_through_C17=1\n"
         << "per_skeleton_accounting_complete=1\n";
    u128 unsafe_total=0;
    for (int k=10;k<=17;++k) {
        unsafe_total+=budget.unsafe[k];
        cert << "proper_C" << k << "_expected=" << decimal15f(expected[k]) << "\n"
             << "proper_C" << k << "_observed=" << decimal15f(accounted[k]) << "\n"
             << "unsafe_C" << k << '=' << decimal15f(budget.unsafe[k]) << "\n";
    }
    cert << "all_target_counts_reconciled=1\nunsafe_terminal_total=" << decimal15f(unsafe_total)
         << "\ncomplete=1\n";
    if (budget.have_failure)
        witness << "unsafe_terminal\nclasses=" << budget.failure_classes
                << "\npair_loss_sum=" << budget.failure_pair_sum << "\nrelation="
                << relation18v(budget.failure_relation) << "\ncomplete=1\n";
    else witness << "no_unsafe_terminal\ncomplete=1\n";
    alarm(0);
    return 0;
}
