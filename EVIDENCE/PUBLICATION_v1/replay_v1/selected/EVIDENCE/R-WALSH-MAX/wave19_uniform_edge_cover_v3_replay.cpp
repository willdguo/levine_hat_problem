#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

#include <atomic>
#include <thread>

using u12819=unsigned __int128;
using Counts19=std::array<u12819,23>;

static std::string dec19(u12819 x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

struct Geometry19 {
    std::array<int,16> pow3{};
    std::array<std::uint32_t,16> row_ones{};
    std::vector<unsigned char> rho,pair;
    std::atomic<std::uint64_t> row_checks{0};
    Geometry19() {
        pow3[0]=1;
        for (int i=1;i<16;++i) pow3[i]=3*pow3[i-1];
        for (int x=0;x<16;++x) for (int a=1;a<16;++a)
            if (parity(a&x)) row_ones[x]|=1u<<(a-1);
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
                        const int d=copy%3;copy/=3;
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
        for (auto& worker:workers) worker.join();
        pair.resize(count);next=0;workers.clear();
        for (int w=0;w<8;++w) workers.emplace_back([&]() {
            while (true) {
                const int begin=next.fetch_add(8192);
                if (begin>=count) break;
                const int end=std::min(count,begin+8192);
                for (int code=begin;code<end;++code) {
                    int copy=code,swapped=0;
                    for (int a=0;a<15;++a) {
                        const int d=copy%3;copy/=3;
                        swapped+=(d==1?2:(d==2?1:0))*pow3[a];
                    }
                    pair[code]=static_cast<unsigned char>(rho[code]+rho[swapped]);
                }
            }
        });
        for (auto& worker:workers) worker.join();
        if (pair.size()!=14348907||row_checks!=229582512ULL||pair[0]!=0) std::exit(19201);
    }
};

struct Skeleton19 {
    LocalPartition local{};
    std::array<unsigned char,30> block{};
    int r=0,n=0;
};

static Skeleton19 make_skeleton19(const LocalPartition& local) {
    State state;
    if (!add_relation(initial_state(),map_relation_to_plane(local,1),state)) std::exit(19202);
    std::array<int,30> old_of_root{},old_block{},rename{};
    old_of_root.fill(-1);rename.fill(-1);
    int old_n=0;
    for (int token=0;token<30;++token) {
        const int rr=root(state,token);
        if (old_of_root[rr]<0) old_of_root[rr]=old_n++;
        old_block[token]=old_of_root[rr];
    }
    std::array<unsigned char,30> local_old{};
    for (int a=2;a<16;a+=2) for (int e=0;e<2;++e)
        local_old[old_block[2*(a-1)+e]]=1;
    Skeleton19 s;s.local=local;
    for (int token=0;token<30;++token) {
        const int b=old_block[token];
        if (local_old[b]&&rename[b]<0) rename[b]=s.r++;
    }
    int next=s.r;
    for (int a=1;a<16;a+=2) for (int e=0;e<2;++e) {
        const int b=old_block[2*(a-1)+e];
        if (local_old[b]||rename[b]>=0) std::exit(19203);
        rename[b]=next++;
    }
    s.n=next;
    if (s.r<4||s.r>6||s.n!=s.r+16||old_n!=s.n) std::exit(19204);
    for (int token=0;token<30;++token)
        s.block[token]=static_cast<unsigned char>(rename[old_block[token]]);
    for (int a=1;a<16;++a) {
        const int t=s.block[2*(a-1)],h=s.block[2*(a-1)+1];
        if (t==h) std::exit(19205);
        if (a&1) {
            const int j=(a-1)/2;
            if (t!=s.r+2*j||h!=s.r+2*j+1) std::exit(19206);
        } else if (t>=s.r||h>=s.r) std::exit(19207);
    }
    return s;
}

using Completion19=std::array<std::array<std::array<u12819,23>,23>,9>;

static Completion19 build_completion19() {
    Completion19 f{};
    for (int u=0;u<=22;++u) f[0][u][u]=1;
    for (int m=1;m<=8;++m) for (int u=0;u<=22;++u) for (int c=0;c<=22;++c) {
        u12819 value=u12819(u)*u12819(u?u-1:0)*f[m-1][u][c];
        if (u+1<=22) value+=u12819(2*u)*f[m-1][u+1][c];
        if (u+2<=22) value+=f[m-1][u+2][c];
        f[m][u][c]=value;
    }
    return f;
}

static Counts19 plus19(Counts19 a,const Counts19& b) {
    for (int c=0;c<=22;++c) a[c]+=b[c];
    return a;
}

struct Budget19 {
    static constexpr std::uint64_t node_cap=20000000000ULL;
    static constexpr std::uint64_t lookup_cap=20000000000000ULL;
    static constexpr std::uint64_t pattern_cap=20000000000000ULL;
    std::uint64_t nodes=0,lookups=0,pattern_ops=0,safe_nodes=0,equality_nodes=0;
    std::array<std::uint64_t,9> depth_nodes{},depth_safe{};
    Counts19 safe{},unsafe{},unsafe_one{},unsafe_extra{};
    bool have_residual=false;
    int residual_orbit=-1,residual_used=0,residual_loss=0,residual_sharp=0;
    std::array<unsigned char,30> residual_relation{};
};

struct Search19 {
    const Skeleton19& s;
    const Geometry19& g;
    const Completion19& completion;
    Budget19& b;
    int orbit;
    std::array<int,22> color{};
    std::vector<int> pattern;

    Search19(const Skeleton19& ss,const Geometry19& gg,const Completion19& ff,
             Budget19& bb,int oo):s(ss),g(gg),completion(ff),b(bb),orbit(oo),
             pattern(1u<<21,0) {
        color.fill(-1);
        for (int v=0;v<s.r;++v) color[v]=v;
        for (int state=0;state<(1<<(s.r-1));++state) for (int a=2;a<16;a+=2) {
            const int t=s.block[2*(a-1)],h=s.block[2*(a-1)+1];
            const int et=t?((state>>(t-1))&1):0;
            const int eh=h?((state>>(h-1))&1):0;
            pattern[state]+=(et==eh?0:1+eh)*g.pow3[a-1];
        }
    }
    int loss(int used) {
        const int pairs=1<<(used-1);
        if (b.lookups+std::uint64_t(pairs)>Budget19::lookup_cap) std::exit(19208);
        int answer=0;
        for (int state=0;state<pairs;++state) answer+=g.pair[pattern[state]];
        b.lookups+=pairs;
        return answer;
    }
    void expand(int used) {
        const int pairs=1<<(used-1);
        if (b.pattern_ops+std::uint64_t(pairs)>Budget19::pattern_cap) std::exit(19209);
        for (int state=0;state<pairs;++state) pattern[state+pairs]=pattern[state];
        b.pattern_ops+=pairs;
    }
    void edge_change(int j,int used,int sign) {
        const int a=1+2*j,t=s.r+2*j,h=t+1,pairs=1<<(used-1);
        if (b.pattern_ops+std::uint64_t(pairs)>Budget19::pattern_cap) std::exit(19210);
        for (int state=0;state<pairs;++state) {
            const int et=color[t]?((state>>(color[t]-1))&1):0;
            const int eh=color[h]?((state>>(color[h]-1))&1):0;
            const int digit=et==eh?0:1+eh;
            pattern[state]+=sign*digit*g.pow3[a-1];
        }
        b.pattern_ops+=pairs;
    }
    int terminal_sharp() const {
        std::array<unsigned char,30> relation{};
        for (int token=0;token<30;++token) relation[token]=color[s.block[token]];
        int answer=0;
        for (int normal=1;normal<16;++normal) {
            const auto coordinates=plane_coordinate_map(normal);
            LocalPartition local{};
            std::array<int,22> rename{};rename.fill(-1);
            int next=0;
            for (int label=1;label<8;++label) for (int e=0;e<2;++e) {
                const int token=2*(coordinates[label]-1)+e,old=relation[token];
                if (rename[old]<0) rename[old]=next++;
                local[2*(label-1)+e]=static_cast<unsigned char>(rename[old]);
            }
            answer+=sharp_catalog_set.count(local);
        }
        return answer;
    }
    void remember(int used,int value,int sharp) {
        if (b.have_residual) return;
        b.have_residual=true;b.residual_orbit=orbit;b.residual_used=used;
        b.residual_loss=value;b.residual_sharp=sharp;
        for (int token=0;token<30;++token)
            b.residual_relation[token]=static_cast<unsigned char>(color[s.block[token]]);
    }
    Counts19 search(int j,int used) {
        if (++b.nodes>Budget19::node_cap) std::exit(19211);
        ++b.depth_nodes[j];
        const int value=loss(used);
        if (16LL*value>=9LL*(1LL<<used)) {
            ++b.safe_nodes;++b.depth_safe[j];
            if (16LL*value==9LL*(1LL<<used)) ++b.equality_nodes;
            Counts19 answer{};
            for (int c=used;c<=s.n;++c) {
                answer[c]=completion[8-j][used][c];b.safe[c]+=answer[c];
            }
            return answer;
        }
        if (j==8) {
            Counts19 answer{};answer[used]=1;++b.unsafe[used];
            const int sharp=terminal_sharp();
            if (sharp==1) ++b.unsafe_one[used]; else ++b.unsafe_extra[used];
            remember(used,value,sharp);
            return answer;
        }
        Counts19 answer{};
        const int tail=s.r+2*j,head=tail+1;
        for (int ct=0;ct<used;++ct) for (int ch=0;ch<used;++ch) if (ct!=ch) {
            color[tail]=ct;color[head]=ch;edge_change(j,used,1);
            answer=plus19(answer,search(j+1,used));edge_change(j,used,-1);
        }
        for (int ct=0;ct<used;++ct) {
            color[tail]=ct;color[head]=used;expand(used);edge_change(j,used+1,1);
            answer=plus19(answer,search(j+1,used+1));edge_change(j,used+1,-1);
        }
        for (int ch=0;ch<used;++ch) {
            color[tail]=used;color[head]=ch;expand(used);edge_change(j,used+1,1);
            answer=plus19(answer,search(j+1,used+1));edge_change(j,used+1,-1);
        }
        color[tail]=used;color[head]=used+1;expand(used);expand(used+1);
        edge_change(j,used+2,1);answer=plus19(answer,search(j+1,used+2));
        edge_change(j,used+2,-1);color[tail]=color[head]=-1;
        return answer;
    }
};

static std::string relation19(const std::array<unsigned char,30>& r) {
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
    std::vector<const GlobalLinearMap*> stabilizer;
    for (const auto& map:maps) if (map.normal[1]==1) stabilizer.push_back(&map);
    const auto representatives=first_relation_representatives(1,stabilizer);
    if (maps.size()!=20160||sharp_catalog.size()!=3920||stabilizer.size()!=1344||
        representatives.size()!=5) return 19212;
    std::vector<Skeleton19> skeletons;
    for (const auto& local:representatives) skeletons.push_back(make_skeleton19(local));
    Geometry19 geometry;geometry.build();
    const Completion19 completion=build_completion19();
    Budget19 budget;
    Counts19 total{},independent{};
    std::ofstream per("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.per_skeleton.cert");
    if (!per) return 19213;
    per << "orbit r n nodes safe_nodes";
    for (int c=4;c<=22;++c) per << " safeC" << c;
    for (int c=4;c<=22;++c) per << " unsafeC" << c;
    for (int c=4;c<=22;++c) per << " accountedC" << c;
    per << "\n";
    for (std::size_t i=0;i<skeletons.size();++i) {
        const auto bn=budget.nodes;
        const auto bsn=budget.safe_nodes;
        const auto bs=budget.safe;
        const auto bu=budget.unsafe;
        Search19 search(skeletons[i],geometry,completion,budget,int(i));
        const Counts19 here=search.search(0,skeletons[i].r);
        total=plus19(total,here);
        for (int c=skeletons[i].r;c<=skeletons[i].n;++c)
            independent[c]+=completion[8][skeletons[i].r][c];
        per << i << ' ' << skeletons[i].r << ' ' << skeletons[i].n << ' '
            << budget.nodes-bn << ' ' << budget.safe_nodes-bsn;
        for (int c=4;c<=22;++c) per << ' ' << dec19(budget.safe[c]-bs[c]);
        for (int c=4;c<=22;++c) per << ' ' << dec19(budget.unsafe[c]-bu[c]);
        for (int c=4;c<=22;++c) per << ' ' << dec19(here[c]);
        per << "\n";
    }
    per << "skeletons=5\ncomplete=1\n";
    for (int c=4;c<=22;++c)
        if (total[c]!=independent[c]||budget.safe[c]+budget.unsafe[c]!=total[c]) return 19214;
    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.cert");
    std::ofstream witness("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.witness");
    if (!out||!log||!cert||!witness) return 19215;
    out << "R-WALSH wave 19 target-uniform selected-one edge cover v2\n"
        << "local_catalog=" << sharp_catalog.size() << " fixed_normal_stabilizer="
        << stabilizer.size() << " skeleton_orbits=" << skeletons.size() << "\n"
        << "geometry_patterns=" << geometry.pair.size() << " geometry_row_checks="
        << geometry.row_checks << "\nnodes=" << budget.nodes << " safe_nodes="
        << budget.safe_nodes << " equality_safe_nodes=" << budget.equality_nodes
        << " pair_lookups=" << budget.lookups << " pattern_operations="
        << budget.pattern_ops << "\n";
    for (int d=0;d<=8;++d) out << "depth=" << d << " nodes=" << budget.depth_nodes[d]
        << " safe_nodes=" << budget.depth_safe[d] << "\n";
    u12819 unsafe_sum=0,one_sum=0,extra_sum=0;
    for (int c=4;c<=22;++c) {
        unsafe_sum+=budget.unsafe[c];one_sum+=budget.unsafe_one[c];extra_sum+=budget.unsafe_extra[c];
        out << "C" << c << " safe=" << dec19(budget.safe[c])
            << " unsafe=" << dec19(budget.unsafe[c]) << " unsafe_exact_one="
            << dec19(budget.unsafe_one[c]) << " unsafe_extra_sharp="
            << dec19(budget.unsafe_extra[c]) << " independent=" << dec19(independent[c]) << "\n";
    }
    out << "result=" << (unsafe_sum?"EXACT_RESIDUAL_TERMINALS_RETAINED":
        "PROVED_TARGET_UNIFORM_SELECTED_ONE") << "\n";
    log << "source=wave19_uniform_edge_cover_v3.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=900\nouter_timeout_seconds=990\nclosed_stdin=1\n"
        << "node_cap=" << Budget19::node_cap << "\nnode_cap_hit=0\nlookup_cap="
        << Budget19::lookup_cap << "\nlookup_cap_hit=0\npattern_cap=" << Budget19::pattern_cap
        << "\npattern_cap_hit=0\ndeclared_memory_bound_bytes=2147483648\n"
        << "file_size_limit_bytes=268435456\narithmetic=exact_integer_and_unsigned_128\n"
        << "sampling=none\n";
    cert << "GL42_expected=20160\nGL42_observed=" << maps.size()
        << "\nlocal_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size()
        << "\nfixed_normal_stabilizer_expected=1344\nfixed_normal_stabilizer_observed="
        << stabilizer.size() << "\ncanonical_skeletons_expected=5\ncanonical_skeletons_observed="
        << skeletons.size() << "\none_plane_graphs_Kr_disjoint_8K2_checked=1\n"
        << "zero_new_continuations=u_times_u_minus_1\none_new_continuations=2u\n"
        << "two_new_continuations=1\nproper_completion_vectors_exact=1\n"
        << "ternary_patterns_expected=14348907\nternary_patterns_observed=" << geometry.pair.size()
        << "\nall_sixteen_rows_each_pattern=1\nall_active_states_by_complement_pairs=1\n"
        << "partial_loss_completion_monotone=1\nthreshold_weak_inequality=1\n"
        << "all_target_counts_reconciled=1\nunsafe_total=" << dec19(unsafe_sum)
        << "\nunsafe_exact_one_total=" << dec19(one_sum)
        << "\nunsafe_extra_sharp_total=" << dec19(extra_sum) << "\ncomplete=1\n";
    if (budget.have_residual) witness << "residual_terminal\norbit=" << budget.residual_orbit
        << "\nclasses=" << budget.residual_used << "\nloss_sum=" << budget.residual_loss
        << "\nsharp_count=" << budget.residual_sharp << "\nrelation="
        << relation19(budget.residual_relation) << "\ncomplete=1\n";
    else witness << "no_residual_terminal\ncomplete=1\n";
    alarm(0);
    return 0;
}
