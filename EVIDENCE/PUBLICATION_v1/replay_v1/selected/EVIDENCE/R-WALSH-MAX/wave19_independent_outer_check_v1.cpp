#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

#include <limits>

using u128o=unsigned __int128;
using s128o=__int128;
using Countso=std::array<u128o,23>;
using Completiono=std::array<std::array<std::array<u128o,23>,23>,9>;

static std::string deco(u128o x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10));x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

struct Skeletono {
    LocalPartition local{};
    std::array<unsigned char,30> block{};
    std::array<std::uint32_t,22> adjacency{};
    int r=0,n=0,loss=0;
};

static Skeletono makeo(const LocalPartition& local) {
    State state;
    if (!add_relation(initial_state(),map_relation_to_plane(local,1),state)) std::exit(19301);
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
    Skeletono s;s.local=local;
    for (int token=0;token<30;++token) {
        const int b=old_block[token];
        if (local_old[b]&&rename[b]<0) rename[b]=s.r++;
    }
    int next=s.r;
    for (int a=1;a<16;a+=2) for (int e=0;e<2;++e) {
        const int b=old_block[2*(a-1)+e];
        if (local_old[b]||rename[b]>=0) std::exit(19302);
        rename[b]=next++;
    }
    s.n=next;
    if (s.r<4||s.r>6||s.n!=s.r+16||old_n!=s.n) std::exit(19303);
    for (int token=0;token<30;++token)
        s.block[token]=static_cast<unsigned char>(rename[old_block[token]]);
    for (int i=0;i<30;++i) for (int j=i+1;j<30;++j) if ((state.forbidden[i]>>j)&1u) {
        const int x=s.block[i],y=s.block[j];
        if (x==y) std::exit(19304);
        s.adjacency[x]|=1u<<y;s.adjacency[y]|=1u<<x;
    }
    for (int x=0;x<s.n;++x) for (int y=x+1;y<s.n;++y) {
        bool expected=x<s.r&&y<s.r;
        for (int j=0;j<8;++j)
            expected=expected||((x==s.r+2*j&&y==s.r+2*j+1));
        if (bool((s.adjacency[x]>>y)&1u)!=expected) std::exit(19305);
    }
    for (int bits=0;bits<(1<<s.r);++bits) {
        int best=100;
        for (int x=0;x<16;++x) {
            int cost=0;
            for (int a=2;a<16;a+=2) {
                const int t=s.block[2*(a-1)],h=s.block[2*(a-1)+1];
                const int et=(bits>>t)&1,eh=(bits>>h)&1;
                if (et!=eh&&parity(a&x)!=eh) ++cost;
            }
            best=std::min(best,cost);
        }
        s.loss+=best;
    }
    return s;
}

static Completiono recurrenceo() {
    Completiono f{};
    for (int u=0;u<=22;++u) f[0][u][u]=1;
    for (int m=1;m<=8;++m) for (int u=0;u<=22;++u) for (int c=0;c<=22;++c) {
        u128o value=u128o(u)*u128o(u?u-1:0)*f[m-1][u][c];
        if (u+1<=22) value+=u128o(2*u)*f[m-1][u+1][c];
        if (u+2<=22) value+=f[m-1][u+2][c];
        f[m][u][c]=value;
    }
    return f;
}

static u128o powero(u128o x,int e) {
    u128o answer=1;
    while (e--) answer*=x;
    return answer;
}

static u128o factorialo(int n) {
    u128o answer=1;
    for (int i=2;i<=n;++i) answer*=i;
    return answer;
}

static u128o chooseo(int n,int k) {
    if (k<0||k>n) return 0;
    u128o answer=1;
    for (int i=1;i<=k;++i) answer=answer*(n-k+i)/i;
    return answer;
}

static u128o closedo(int r,int c) {
    s128o sum=0;
    for (int q=0;q<=c;++q) {
        u128o falling=1;
        for (int j=0;j<r;++j) falling*=q>=j+1?q-j:0;
        const u128o proper=falling*powero(u128o(q)*u128o(q? q-1:0),8);
        const u128o magnitude=chooseo(c,q)*proper;
        if ((c-q)&1) sum-=s128o(magnitude); else sum+=s128o(magnitude);
    }
    if (sum<0||u128o(sum)%factorialo(c)) std::exit(19306);
    return u128o(sum)/factorialo(c);
}

static int swapo(int code,const std::array<int,16>& pow3) {
    int answer=0;
    for (int e=0;e<15;++e) {
        const int d=code%3;code/=3;
        answer+=(d==1?2:(d==2?1:0))*pow3[e];
    }
    return answer;
}

static std::string read_allo(const std::string& path) {
    std::ifstream in(path,std::ios::binary);
    if (!in) std::exit(19307);
    std::string text((std::istreambuf_iterator<char>(in)),std::istreambuf_iterator<char>());
    if (!in.eof()) std::exit(19308);
    return text;
}

int main() {
    alarm(600);
    build_sharp_catalog();
    const auto maps=generate_global_maps();
    if (sharp_catalog.size()!=3920||maps.size()!=20160) return 19309;
    std::vector<const GlobalLinearMap*> stabilizer;
    for (const auto& map:maps) if (map.normal[1]==1) stabilizer.push_back(&map);
    const auto representatives=first_relation_representatives(1,stabilizer);
    if (stabilizer.size()!=1344||representatives.size()!=5) return 19310;

    std::set<LocalPartition> orbit_union;
    std::vector<std::size_t> orbit_sizes;
    std::uint64_t orbit_images=0;
    for (const auto& representative:representatives) {
        std::set<LocalPartition> orbit;
        for (const auto* map:stabilizer) for (int z=0;z<16;++z) for (int epsilon=0;epsilon<2;++epsilon) {
            if (++orbit_images>1000000) return 19311;
            const auto image=transform_local_relation(representative,1,*map,z,epsilon);
            if (!sharp_catalog_set.count(image)) return 19312;
            orbit.insert(image);
        }
        orbit_sizes.push_back(orbit.size());
        for (const auto& image:orbit) if (!orbit_union.insert(image).second) return 19313;
    }
    std::sort(orbit_sizes.begin(),orbit_sizes.end());
    if (orbit_sizes!=std::vector<std::size_t>({112,448,672,1344,1344})||
        orbit_union!=sharp_catalog_set) return 19314;

    std::map<int,std::uint64_t> block_hist,loss_hist,rep_block_hist,rep_loss_hist;
    for (const auto& local:sharp_catalog) {
        const auto s=makeo(local);++block_hist[s.r];++loss_hist[s.loss];
    }
    std::vector<Skeletono> skeletons;
    for (const auto& local:representatives) {
        skeletons.push_back(makeo(local));++rep_block_hist[skeletons.back().r];
        ++rep_loss_hist[skeletons.back().loss];
    }
    if (block_hist!=std::map<int,std::uint64_t>({{4,2016},{5,560},{6,1344}})||
        loss_hist!=std::map<int,std::uint64_t>({{3,2016},{6,560},{12,1344}})||
        rep_block_hist!=std::map<int,std::uint64_t>({{4,2},{5,2},{6,1}})||
        rep_loss_hist!=std::map<int,std::uint64_t>({{3,2},{6,2},{12,1}})) return 19315;

    const Completiono completion=recurrenceo();
    for (int r=4;r<=6;++r) for (int c=r;c<=r+16;++c)
        if (completion[8][r][c]!=closedo(r,c)) return 19316;

    std::ifstream per("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.per_skeleton.cert");
    if (!per) return 19317;
    std::string line;
    std::getline(per,line);
    if (line.rfind("orbit r n nodes safe_nodes safeC4",0)!=0) return 19318;
    std::array<u128o,23> totals{};
    std::uint64_t total_nodes=0,total_safe_nodes=0,parsed_lines=1;
    for (std::size_t i=0;i<skeletons.size();++i) {
        std::getline(per,line);++parsed_lines;
        std::istringstream in(line);
        std::uint64_t index,r,n,nodes,safe_nodes;
        if (!(in>>index>>r>>n>>nodes>>safe_nodes)||index!=i||r!=std::uint64_t(skeletons[i].r)||
            n!=std::uint64_t(skeletons[i].n)) return 19319;
        std::array<u128o,23> safe{},unsafe{},accounted{};
        for (int c=4;c<=22;++c) { std::string x;if (!(in>>x)) return 19320;safe[c]=std::stoull(x); }
        for (int c=4;c<=22;++c) { std::string x;if (!(in>>x)) return 19321;unsafe[c]=std::stoull(x); }
        for (int c=4;c<=22;++c) { std::string x;if (!(in>>x)) return 19322;accounted[c]=std::stoull(x); }
        if (in>>std::ws&&!in.eof()) return 19323;
        for (int c=4;c<=22;++c) {
            const u128o expected=(c>=skeletons[i].r&&c<=skeletons[i].n)?
                completion[8][skeletons[i].r][c]:0;
            if (unsafe[c]!=0||safe[c]!=expected||accounted[c]!=expected) return 19324;
            totals[c]+=accounted[c];
        }
        total_nodes+=nodes;total_safe_nodes+=safe_nodes;
    }
    std::getline(per,line);++parsed_lines;if (line!="skeletons=5") return 19325;
    std::getline(per,line);++parsed_lines;if (line!="complete=1") return 19326;
    if (parsed_lines>10000||!per||per.peek()!=std::char_traits<char>::eof()) return 19327;
    if (total_nodes!=781019068ULL||total_safe_nodes!=767919851ULL) return 19328;

    const std::array<std::uint64_t,23> expected={0,0,0,0,859963392ULL,101540036608ULL,
        2522429981696ULL,20019511331072ULL,67359850116352ULL,114793520902272ULL,
        111147315207104ULL,66056814147968ULL,25422197183200ULL,6576670457376ULL,
        1173176073936ULL,146624747424ULL,12934168256ULL,804135024ULL,34813992ULL,
        1021552ULL,19274ULL,210ULL,1ULL};
    for (int c=4;c<=22;++c) if (totals[c]!=expected[c]) return 19329;

    std::array<int,16> pow3{};pow3[0]=1;
    for (int i=1;i<16;++i) pow3[i]=3*pow3[i-1];
    const int words=pow3[15];
    if (words>20000000) return 19330;
    std::array<std::uint32_t,16> walsh{};
    for (int x=0;x<16;++x) for (int a=1;a<16;++a)
        if (parity(a&x)) walsh[x]|=1u<<(a-1);
    std::vector<unsigned char> rho(words);
    std::uint64_t row_checks=0,rho_sum=0,pair_sum=0;
    int pair_max=0;
    for (int code=0;code<words;++code) {
        int copy=code;std::uint32_t active=0,head=0;
        for (int e=0;e<15;++e) {
            const int d=copy%3;copy/=3;
            if (d) active|=1u<<e;
            if (d==2) head|=1u<<e;
        }
        int best=16;
        for (int x=0;x<16;++x) {
            best=std::min(best,__builtin_popcount((active&walsh[x])^head));++row_checks;
        }
        rho[code]=static_cast<unsigned char>(best);rho_sum+=best;
    }
    if (row_checks>300000000||row_checks!=229582512ULL||rho_sum!=29852188ULL) return 19331;
    for (int code=0;code<words;++code) {
        const int swapped=swapo(code,pow3);
        if (swapo(swapped,pow3)!=code) return 19332;
        const int value=rho[code]+rho[swapped];pair_sum+=value;pair_max=std::max(pair_max,value);
    }
    if (pair_sum!=59704376ULL||pair_max!=11) return 19333;

    std::uint64_t orientation_cases=0,dormant_cases=0,threshold_cases=0;
    for (int et=0;et<2;++et) for (int eh=0;eh<2;++eh) {
        const int d=et==eh?0:1+eh;
        const int dc=(1-et)==(1-eh)?0:1+(1-eh);
        if (dc!=(d==1?2:(d==2?1:0))) return 19334;
        ++orientation_cases;
    }
    for (int u=1;u<=22;++u) for (int c=u;c<=22;++c) {
        const std::uint64_t factor=1ULL<<(c-u);
        if ((std::uint64_t(1)<<u)*factor!=(std::uint64_t(1)<<c)) return 19335;
        ++dormant_cases;
        const std::uint64_t numerator=9ULL*(1ULL<<u);
        const std::uint64_t floor=numerator/16;
        for (std::uint64_t l=floor;l<=floor+1;++l) {
            const bool small=16*l>=numerator;
            const bool lifted=16*(l*factor)>=9ULL*(1ULL<<c);
            const bool equal_small=16*l==numerator;
            const bool equal_lifted=16*(l*factor)==9ULL*(1ULL<<c);
            if (small!=lifted||equal_small!=equal_lifted) return 19336;
            ++threshold_cases;
        }
    }

    const std::string aggregate=read_allo("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.out");
    const std::string certificate=read_allo("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.cert");
    const std::string witness=read_allo("EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.witness");
    if (aggregate.find("result=PROVED_TARGET_UNIFORM_SELECTED_ONE\n")==std::string::npos||
        aggregate.find("equality_safe_nodes=3948255") == std::string::npos||
        certificate.find("unsafe_total=0\nunsafe_exact_one_total=0\nunsafe_extra_sharp_total=0\ncomplete=1\n")==std::string::npos||
        witness!="no_residual_terminal\ncomplete=1\n") return 19337;

    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave19_independent_outer_check_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave19_independent_outer_check_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave19_independent_outer_check_v1.cert");
    if (!out||!log||!cert) return 19338;
    out << "R-WALSH wave 19 independent selected-one outer check v1\n"
        << "GL42=" << maps.size() << " fixed_normal_stabilizer=" << stabilizer.size()
        << " local_catalog=" << sharp_catalog.size() << " orbit_sizes=112,448,672,1344,1344\n"
        << "skeletons=" << skeletons.size() << " block_hist=4:2,5:2,6:1"
        << " selected_loss_hist=3:2,6:2,12:1\n"
        << "proper_counts_recurrence_and_chromatic_inclusion_exclusion_match=1\n"
        << "decisive_nodes=" << total_nodes << " decisive_safe_nodes=" << total_safe_nodes
        << " unsafe_terminals=0\nternary_words=" << words << " row_checks=" << row_checks
        << " rho_sum=" << rho_sum << " pair_sum=" << pair_sum << " pair_max=" << pair_max
        << "\norientation_cases=" << orientation_cases << " dormant_cases=" << dormant_cases
        << " threshold_boundary_cases=" << threshold_cases
        << "\nresult=INDEPENDENT_SELECTED_ONE_RECONCILED\n";
    log << "source=wave19_independent_outer_check_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=600\nouter_timeout_seconds=690\nclosed_stdin=1\n"
        << "declared_memory_bound_bytes=1073741824\nfile_size_limit_bytes=67108864\n"
        << "geometry_word_cap=20000000\nrow_check_cap=300000000\norbit_image_cap=1000000\n"
        << "parsed_line_cap=10000\nall_caps_hit=0\narithmetic=exact_integer\nsampling=none\n";
    cert << "input_per_skeleton_read_to_exact_eof=1\naggregate_read_to_exact_eof=1\n"
        << "aggregate_certificate_read_to_exact_eof=1\nwitness_read_to_exact_eof=1\n"
        << "local_catalog_3920_rebuilt=1\nGL42_20160_rebuilt=1\n"
        << "fixed_normal_stabilizer_1344_rebuilt=1\nfive_orbits_disjoint_and_cover_catalog=1\n"
        << "all_one_plane_equality_and_conflict_graphs_checked=1\n"
        << "all_catalog_local_loss_values_recomputed=1\nproper_counts_two_independent_formulas=1\n"
        << "per_skeleton_every_target_safe_plus_unsafe_reconciled=5\nunsafe_terminals=0\n"
        << "all_ternary_losses_recomputed_by_active_head_formula=1\n"
        << "all_ternary_complement_involutions_checked=1\nendpoint_orientation_truth_table_checked=1\n"
        << "dormant_projection_and_threshold_equalities_checked_through_C22=1\n"
        << "completion_signature_DP_required=0\nreason=no_residual_prefix_or_terminal\ncomplete=1\n";
    alarm(0);
    return 0;
}
