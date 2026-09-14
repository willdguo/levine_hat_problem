#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

#define main wave15_partial_loss_frontier_v1_main
#include "wave15_partial_loss_frontier_v1.cpp"
#undef main

#include <limits>

using Counts19u=std::array<u128,23>;

struct Skeleton19u {
    LocalPartition local{};
    std::array<unsigned char,30> block{};
    int r=0,n=0;
};

static Skeleton19u skeleton19u(const LocalPartition& local) {
    State state;
    if (!add_relation(initial_state(),map_relation_to_plane(local,1),state)) std::exit(19101);
    std::array<int,30> old_of_root{};
    old_of_root.fill(-1);
    std::array<int,30> old_block{};
    int old_n=0;
    for (int token=0;token<30;++token) {
        const int rr=root(state,token);
        if (old_of_root[rr]<0) old_of_root[rr]=old_n++;
        old_block[token]=old_of_root[rr];
    }
    std::array<unsigned char,30> local_old{};
    for (int a=1;a<16;++a) if (!parity(a&1))
        for (int e=0;e<2;++e) local_old[old_block[2*(a-1)+e]]=1;
    Skeleton19u s;
    s.local=local;
    std::array<int,30> rename{};
    rename.fill(-1);
    for (int token=0;token<30;++token) {
        const int b=old_block[token];
        if (local_old[b]&&rename[b]<0) rename[b]=s.r++;
    }
    int next=s.r;
    for (int a=1;a<16;a+=2) for (int e=0;e<2;++e) {
        const int b=old_block[2*(a-1)+e];
        if (local_old[b]||rename[b]>=0) std::exit(19102);
        rename[b]=next++;
    }
    s.n=next;
    if (s.r<4||s.r>6||s.n!=s.r+16||old_n!=s.n) std::exit(19103);
    for (int token=0;token<30;++token) {
        if (rename[old_block[token]]<0) std::exit(19104);
        s.block[token]=static_cast<unsigned char>(rename[old_block[token]]);
    }
    for (int a=1;a<16;++a) {
        const int t=s.block[2*(a-1)],h=s.block[2*(a-1)+1];
        if (t==h) std::exit(19105);
        if (parity(a&1)) {
            const int position=(a-1)/2;
            if (t!=s.r+2*position||h!=s.r+2*position+1) std::exit(19106);
        } else if (t>=s.r||h>=s.r) std::exit(19107);
    }
    return s;
}

static Counts19u add19u(Counts19u a,const Counts19u& b) {
    for (int c=0;c<=22;++c) a[c]+=b[c];
    return a;
}

static std::array<std::array<std::array<u128,23>,23>,9> completion19u() {
    std::array<std::array<std::array<u128,23>,23>,9> f{};
    for (int u=0;u<=22;++u) f[0][u][u]=1;
    for (int m=1;m<=8;++m) for (int u=0;u<=22;++u) for (int c=0;c<=22;++c) {
        u128 value=u128(u)*u128(u-1)*f[m-1][u][c];
        if (u+1<=22) value+=u128(2*u)*f[m-1][u+1][c];
        if (u+2<=22) value+=f[m-1][u+2][c];
        f[m][u][c]=value;
    }
    return f;
}

struct Budget19u {
    static constexpr std::uint64_t node_cap=20000000000ULL;
    static constexpr std::uint64_t lookup_cap=20000000000000ULL;
    static constexpr std::uint64_t pattern_cap=20000000000000ULL;
    std::uint64_t nodes=0,lookups=0,pattern_ops=0,safe_nodes=0,equality_nodes=0;
    std::array<std::uint64_t,9> depth_nodes{},depth_safe{};
    Counts19u safe{},unsafe{},unsafe_exact_one{},unsafe_extra{};
    bool have_residual=false;
    int residual_orbit=-1,residual_used=0,residual_loss=0,residual_sharp=0;
    std::array<unsigned char,30> residual_relation{};
};

struct Search19u {
    const Skeleton19u& s;
    const Geometry15f& g;
    const std::array<std::array<std::array<u128,23>,23>,9>& completion;
    Budget19u& b;
    int orbit=0;
    std::array<int,22> color{};
    std::vector<int> pattern;

    Search19u(const Skeleton19u& ss,const Geometry15f& gg,
              const std::array<std::array<std::array<u128,23>,23>,9>& ff,
              Budget19u& bb,int oo):s(ss),g(gg),completion(ff),b(bb),orbit(oo),
              pattern(1u<<21,0) {
        color.fill(-1);
        for (int v=0;v<s.r;++v) color[v]=v;
        const int pairs=1<<(s.r-1);
        for (int state=0;state<pairs;++state) for (int a=2;a<16;a+=2) {
            const int t=s.block[2*(a-1)],h=s.block[2*(a-1)+1];
            const int et=t?((state>>(t-1))&1):0;
            const int eh=h?((state>>(h-1))&1):0;
            const int digit=et==eh?0:1+eh;
            pattern[state]+=digit*g.pow3[a-1];
        }
    }

    int loss(int used) {
        const int pairs=1<<(used-1);
        if (b.lookups+std::uint64_t(pairs)>Budget19u::lookup_cap) std::exit(19108);
        int answer=0;
        for (int state=0;state<pairs;++state) answer+=g.pair[pattern[state]];
        b.lookups+=pairs;
        return answer;
    }

    void expand_one(int used) {
        const int old_pairs=1<<(used-1);
        if (b.pattern_ops+std::uint64_t(old_pairs)>Budget19u::pattern_cap) std::exit(19109);
        for (int state=0;state<old_pairs;++state) pattern[state+old_pairs]=pattern[state];
        b.pattern_ops+=old_pairs;
    }

    void change_edge(int edge_position,int used,int sign) {
        const int a=1+2*edge_position;
        const int t=s.r+2*edge_position,h=t+1;
        const int pairs=1<<(used-1);
        if (b.pattern_ops+std::uint64_t(pairs)>Budget19u::pattern_cap) std::exit(19110);
        for (int state=0;state<pairs;++state) {
            const int et=color[t]?((state>>(color[t]-1))&1):0;
            const int eh=color[h]?((state>>(color[h]-1))&1):0;
            const int digit=et==eh?0:1+eh;
            if (!digit) std::exit(19111);
            pattern[state]+=sign*digit*g.pow3[a-1];
        }
        b.pattern_ops+=pairs;
    }

    int sharp_count() const {
        std::array<unsigned char,30> relation{};
        for (int token=0;token<30;++token) relation[token]=color[s.block[token]];
        int count=0;
        for (int normal=1;normal<16;++normal) {
            const auto coordinates=plane_coordinate_map(normal);
            LocalPartition local{};
            std::array<int,22> rename{};
            rename.fill(-1);
            int next=0;
            for (int label=1;label<8;++label) for (int e=0;e<2;++e) {
                const int token=2*(coordinates[label]-1)+e;
                const int old=relation[token];
                if (rename[old]<0) rename[old]=next++;
                local[2*(label-1)+e]=static_cast<unsigned char>(rename[old]);
            }
            count+=sharp_catalog_set.count(local);
        }
        return count;
    }

    void remember(int used,int value,int sharp) {
        if (b.have_residual) return;
        b.have_residual=true;
        b.residual_orbit=orbit;b.residual_used=used;b.residual_loss=value;b.residual_sharp=sharp;
        for (int token=0;token<30;++token)
            b.residual_relation[token]=static_cast<unsigned char>(color[s.block[token]]);
    }

    Counts19u search(int edge,int used) {
        if (++b.nodes>Budget19u::node_cap) std::exit(19112);
        ++b.depth_nodes[edge];
        const int value=loss(used);
        if (16LL*value>=9LL*(1LL<<used)) {
            ++b.safe_nodes;++b.depth_safe[edge];
            if (16LL*value==9LL*(1LL<<used)) ++b.equality_nodes;
            Counts19u answer{};
            for (int c=used;c<=s.n;++c) {
                answer[c]=completion[8-edge][used][c];
                b.safe[c]+=answer[c];
            }
            return answer;
        }
        if (edge==8) {
            Counts19u answer{}; answer[used]=1; ++b.unsafe[used];
            const int sharp=sharp_count();
            if (sharp==1) ++b.unsafe_exact_one[used]; else ++b.unsafe_extra[used];
            remember(used,value,sharp);
            return answer;
        }
        Counts19u answer{};
        const int tail=s.r+2*edge,head=tail+1;
        for (int ct=0;ct<used;++ct) for (int ch=0;ch<used;++ch) if (ct!=ch) {
            color[tail]=ct;color[head]=ch;
            change_edge(edge,used,1);
            answer=add19u(answer,search(edge+1,used));
            change_edge(edge,used,-1);
        }
        for (int ct=0;ct<used;++ct) {
            color[tail]=ct;color[head]=used;
            expand_one(used);change_edge(edge,used+1,1);
            answer=add19u(answer,search(edge+1,used+1));
            change_edge(edge,used+1,-1);
        }
        for (int ch=0;ch<used;++ch) {
            color[tail]=used;color[head]=ch;
            expand_one(used);change_edge(edge,used+1,1);
            answer=add19u(answer,search(edge+1,used+1));
            change_edge(edge,used+1,-1);
        }
        color[tail]=used;color[head]=used+1;
        expand_one(used);expand_one(used+1);change_edge(edge,used+2,1);
        answer=add19u(answer,search(edge+1,used+2));
        change_edge(edge,used+2,-1);
        color[tail]=color[head]=-1;
        return answer;
    }
};

static std::string relation19u(const std::array<unsigned char,30>& r) {
    std::ostringstream out;
    for (int a=1;a<16;++a) {
        if (a>1) out << ' ';
        out << a << ':' << int(r[2*(a-1)]) << '>' << int(r[2*(a-1)+1]);
    }
    return out.str();
}

int main() {
    alarm(900);
    build_sharp_catalog();
    const auto maps=generate_global_maps();
    if (sharp_catalog.size()!=3920||maps.size()!=20160) return 19113;
    std::vector<const GlobalLinearMap*> stabilizer;
    for (const auto& map:maps) if (map.normal[1]==1) stabilizer.push_back(&map);
    const auto representatives=first_relation_representatives(1,stabilizer);
    if (stabilizer.size()!=1344||representatives.size()!=5) return 19114;
    std::vector<Skeleton19u> skeletons;
    for (const auto& relation:representatives) skeletons.push_back(skeleton19u(relation));
    Geometry15f geometry;geometry.build();
    const auto completion=completion19u();
    Budget19u budget;
    std::ofstream per("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v1.per_skeleton.cert");
    if (!per) return 19115;
    per << "orbit r n nodes safe_nodes";
    for (int c=4;c<=22;++c) per << " safeC" << c;
    for (int c=4;c<=22;++c) per << " unsafeC" << c;
    for (int c=4;c<=22;++c) per << " accountedC" << c;
    per << "\n";
    Counts19u total{},independent{};
    for (std::size_t i=0;i<skeletons.size();++i) {
        const auto before_nodes=budget.nodes,before_safe_nodes=budget.safe_nodes;
        const auto before_safe=budget.safe,before_unsafe=budget.unsafe;
        Search19u search(skeletons[i],geometry,completion,budget,int(i));
        const Counts19u here=search.search(0,skeletons[i].r);
        total=add19u(total,here);
        for (int c=skeletons[i].r;c<=skeletons[i].n;++c)
            independent[c]+=completion[8][skeletons[i].r][c];
        per << i << ' ' << skeletons[i].r << ' ' << skeletons[i].n << ' '
            << budget.nodes-before_nodes << ' ' << budget.safe_nodes-before_safe_nodes;
        for (int c=4;c<=22;++c) per << ' ' << decimal15f(budget.safe[c]-before_safe[c]);
        for (int c=4;c<=22;++c) per << ' ' << decimal15f(budget.unsafe[c]-before_unsafe[c]);
        for (int c=4;c<=22;++c) per << ' ' << decimal15f(here[c]);
        per << "\n";
    }
    per << "skeletons=5\ncomplete=1\n";
    for (int c=4;c<=22;++c)
        if (total[c]!=independent[c]||budget.safe[c]+budget.unsafe[c]!=total[c]) return 19116;
    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v1.cert");
    std::ofstream witness("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v1.witness");
    if (!out||!log||!cert||!witness) return 19117;
    out << "R-WALSH wave 19 target-uniform selected-one edge cover v1\n"
        << "local_catalog=" << sharp_catalog.size() << " fixed_normal_stabilizer="
        << stabilizer.size() << " skeleton_orbits=" << skeletons.size() << "\n"
        << "geometry_patterns=" << geometry.pair.size() << " geometry_row_checks="
        << geometry.row_checks << "\nnodes=" << budget.nodes << " safe_nodes="
        << budget.safe_nodes << " equality_safe_nodes=" << budget.equality_nodes
        << " pair_lookups=" << budget.lookups << " pattern_operations="
        << budget.pattern_ops << "\n";
    for (int d=0;d<=8;++d)
        out << "depth=" << d << " nodes=" << budget.depth_nodes[d]
            << " safe_nodes=" << budget.depth_safe[d] << "\n";
    u128 unsafe_sum=0,exact_sum=0,extra_sum=0;
    for (int c=4;c<=22;++c) {
        unsafe_sum+=budget.unsafe[c];exact_sum+=budget.unsafe_exact_one[c];
        extra_sum+=budget.unsafe_extra[c];
        out << "C" << c << " safe=" << decimal15f(budget.safe[c])
            << " unsafe=" << decimal15f(budget.unsafe[c])
            << " unsafe_exact_one=" << decimal15f(budget.unsafe_exact_one[c])
            << " unsafe_extra_sharp=" << decimal15f(budget.unsafe_extra[c])
            << " independent=" << decimal15f(independent[c]) << "\n";
    }
    out << "result=" << (unsafe_sum?"EXACT_RESIDUAL_TERMINALS_RETAINED":
        "PROVED_TARGET_UNIFORM_SELECTED_ONE") << "\n";
    log << "source=wave19_uniform_edge_cover_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=900\nouter_timeout_seconds=990\nclosed_stdin=1\n"
        << "node_cap=" << Budget19u::node_cap << "\nnode_cap_hit=0\nlookup_cap="
        << Budget19u::lookup_cap << "\nlookup_cap_hit=0\npattern_cap="
        << Budget19u::pattern_cap << "\npattern_cap_hit=0\n"
        << "declared_memory_bound_bytes=2147483648\nfile_size_limit_bytes=268435456\n"
        << "arithmetic=exact_integer_and_unsigned_128\nsampling=none\n";
    cert << "GL42_expected=20160\nGL42_observed=" << maps.size()
        << "\nlocal_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size()
        << "\nfixed_normal_stabilizer_expected=1344\nfixed_normal_stabilizer_observed="
        << stabilizer.size() << "\ncanonical_skeletons_expected=5\ncanonical_skeletons_observed="
        << skeletons.size() << "\none_plane_graphs_Kr_disjoint_8K2_checked=1\n"
        << "restricted_growth_edge_recurrence_zero_new=u_times_u_minus_1\n"
        << "restricted_growth_edge_recurrence_one_new=2u\n"
        << "restricted_growth_edge_recurrence_two_new=1\n"
        << "proper_completion_vectors_exact=1\nternary_patterns_expected=14348907\n"
        << "ternary_patterns_observed=" << geometry.pair.size()
        << "\nall_sixteen_rows_each_pattern=1\nall_active_states_by_complement_pairs=1\n"
        << "partial_loss_completion_monotone=1\nthreshold_weak_inequality=1\n"
        << "all_target_counts_reconciled=1\nunsafe_total=" << decimal15f(unsafe_sum)
        << "\nunsafe_exact_one_total=" << decimal15f(exact_sum)
        << "\nunsafe_extra_sharp_total=" << decimal15f(extra_sum) << "\ncomplete=1\n";
    if (budget.have_residual)
        witness << "residual_terminal\norbit=" << budget.residual_orbit
            << "\nclasses=" << budget.residual_used << "\nloss_sum=" << budget.residual_loss
            << "\nsharp_count=" << budget.residual_sharp << "\nrelation="
            << relation19u(budget.residual_relation) << "\ncomplete=1\n";
    else witness << "no_residual_terminal\ncomplete=1\n";
    alarm(0);
    return 0;
}
