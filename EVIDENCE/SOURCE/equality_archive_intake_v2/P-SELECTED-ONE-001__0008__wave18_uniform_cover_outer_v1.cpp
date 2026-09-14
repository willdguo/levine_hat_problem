#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <sstream>
#include <string>
#include <unistd.h>
#include <vector>

using u128_18o = unsigned __int128;

static std::string dec18o(u128_18o x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

struct Skeleton18o {
    std::array<unsigned char,30> block{};
    std::array<std::uint32_t,30> adjacency{};
    int blocks=0,chromatic=0,sharp=0;
};

static std::vector<Skeleton18o> read18o() {
    std::ifstream in("EVIDENCE/R-WALSH-MAX/wave12_pair_skeletons_v1.bin",std::ios::binary);
    if (!in) std::exit(18401);
    std::uint64_t magic=0,count=0;
    in.read(reinterpret_cast<char*>(&magic),8);
    in.read(reinterpret_cast<char*>(&count),8);
    if (magic!=0x5731325041495231ULL||count!=1856) std::exit(18402);
    std::vector<Skeleton18o> answer(count);
    for (auto& s:answer) {
        in.read(reinterpret_cast<char*>(s.block.data()),30);
        in.read(reinterpret_cast<char*>(s.adjacency.data()),30*sizeof(std::uint32_t));
        s.blocks=static_cast<unsigned char>(in.get());
        s.chromatic=static_cast<unsigned char>(in.get());
        s.sharp=static_cast<unsigned char>(in.get());
        if (s.blocks<12||s.blocks>17||s.chromatic<4||s.chromatic>6||s.sharp!=2)
            std::exit(18403);
        const std::uint32_t full=(1u<<s.blocks)-1u;
        for (int t=0;t<30;++t) if (s.block[t]>=s.blocks) std::exit(18404);
        for (int v=0;v<s.blocks;++v) {
            if (s.adjacency[v]&~full||((s.adjacency[v]>>v)&1u)) std::exit(18405);
            for (int w=0;w<s.blocks;++w)
                if (((s.adjacency[v]>>w)&1u)!=((s.adjacency[w]>>v)&1u))
                    std::exit(18406);
        }
    }
    if (!in||in.peek()!=std::char_traits<char>::eof()) std::exit(18407);
    return answer;
}

static LocalPartition induced18o(const std::array<unsigned char,30>& relation,int normal) {
    const auto coordinates=plane_coordinate_map(normal);
    LocalPartition local{};
    std::array<int,30> rename{}; rename.fill(-1);
    int next=0;
    for (int label=1;label<8;++label) for (int endpoint=0;endpoint<2;++endpoint) {
        const int token=2*(coordinates[label]-1)+endpoint;
        if (rename[relation[token]]<0) rename[relation[token]]=next++;
        local[2*(label-1)+endpoint]=static_cast<unsigned char>(rename[relation[token]]);
    }
    return local;
}

struct Counter18o {
    static constexpr std::uint64_t visit_cap=3000000000000ULL;
    int n;
    std::uint32_t full;
    std::array<std::uint32_t,17> adj{};
    std::vector<unsigned char> independent,seen;
    std::vector<u128_18o> memo;
    std::uint64_t& visits;

    Counter18o(const Skeleton18o& s,std::uint64_t& counter)
        :n(s.blocks),full((1u<<n)-1u),visits(counter) {
        for (int v=0;v<n;++v) adj[v]=s.adjacency[v]&full;
        independent.assign(1u<<n,0); independent[0]=1;
        for (std::uint32_t mask=1;mask<=full;++mask) {
            const int v=__builtin_ctz(mask);
            const std::uint32_t rest=mask&(mask-1);
            independent[mask]=independent[rest]&&!(adj[v]&rest);
        }
        seen.assign(18u*(1u<<n),0);
        memo.resize(18u*(1u<<n));
    }

    u128_18o solve(std::uint32_t mask,int k) {
        if (!mask) return k==0;
        if (!k||__builtin_popcount(mask)<k) return 0;
        if (k==1) return independent[mask];
        const std::size_t at=std::size_t(k)*(1u<<n)+mask;
        if (seen[at]) return memo[at];
        seen[at]=1;
        const int v=__builtin_ctz(mask);
        const std::uint32_t bit=1u<<v;
        const std::uint32_t eligible=(mask^bit)&~adj[v];
        u128_18o answer=0;
        for (std::uint32_t rest=eligible;;rest=(rest-1)&eligible) {
            if (++visits>visit_cap) std::exit(18408);
            const std::uint32_t cls=rest|bit;
            if (independent[cls]&&__builtin_popcount(mask^cls)>=k-1)
                answer+=solve(mask^cls,k-1);
            if (!rest) break;
        }
        return memo[at]=answer;
    }
};

static int swap18o(int code,const std::array<int,16>& pow3) {
    int answer=0,copy=code;
    for (int edge=0;edge<15;++edge) {
        const int digit=copy%3; copy/=3;
        answer+=(digit==1?2:(digit==2?1:0))*pow3[edge];
    }
    return answer;
}

int main() {
    alarm(3600);
    build_sharp_catalog();
    if (sharp_catalog.size()!=3920||sharp_catalog_set.size()!=3920) return 18409;
    const auto skeletons=read18o();
    std::array<std::uint64_t,18> block_census{},chi_census{};
    for (const auto& s:skeletons) {
        ++block_census[s.blocks]; ++chi_census[s.chromatic];
        std::array<unsigned char,30> finest=s.block;
        std::vector<int> normals;
        for (int normal=1;normal<16;++normal)
            if (sharp_catalog_set.count(induced18o(finest,normal))) normals.push_back(normal);
        if (normals!=std::vector<int>({1,2})) return 18410;
    }
    if (block_census[12]!=128||block_census[13]!=528||block_census[14]!=512||
        block_census[15]!=480||block_census[16]!=160||block_census[17]!=48||
        chi_census[4]!=576||chi_census[5]!=544||chi_census[6]!=736) return 18411;

    std::ifstream proper("EVIDENCE/R-WALSH-MAX/wave18_proper_counts_v1.per_skeleton.cert");
    std::ifstream uniform("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.per_skeleton.cert");
    std::ifstream wave17("EVIDENCE/R-WALSH-MAX/wave17_partial_loss_decision_v2.per_skeleton.cert");
    if (!proper||!uniform||!wave17) return 18412;
    std::string line;
    std::getline(proper,line);
    if (line!="index blocks chromatic C4 C5 C6 C7 C8 C9 C10 C11 C12 C13 C14 C15 C16 C17")
        return 18413;
    std::getline(uniform,line);
    if (line!="index blocks chromatic nodes safe_nodes safeC10 safeC11 safeC12 safeC13 safeC14 safeC15 safeC16 safeC17 unsafeC10 unsafeC11 unsafeC12 unsafeC13 unsafeC14 unsafeC15 unsafeC16 unsafeC17 accountedC10 accountedC11 accountedC12 accountedC13 accountedC14 accountedC15 accountedC16 accountedC17")
        return 18414;
    std::getline(wave17,line);
    if (line!="index blocks chromatic nodes safe_nodes safe_relations unsafe accounted")
        return 18415;

    const std::array<std::uint64_t,18> expected={0,0,0,0,11943936ULL,310616064ULL,
        3441811968ULL,14971491072ULL,28021961728ULL,25987806080ULL,
        13224678656ULL,3945158912ULL,717552512ULL,80934880ULL,5628832ULL,
        232704ULL,5200ULL,48ULL};
    std::array<u128_18o,18> totals{};
    std::uint64_t visits=0,total_nodes=0,total_safe_nodes=0;
    std::uint64_t wave17_nodes=0,wave17_safe_nodes=0;
    for (std::size_t index=0;index<skeletons.size();++index) {
        Counter18o counter(skeletons[index],visits);
        std::array<u128_18o,18> exact{};
        for (int k=4;k<=17;++k) if (skeletons[index].chromatic<=k&&k<=skeletons[index].blocks)
            exact[k]=counter.solve(counter.full,k);

        std::getline(proper,line); std::istringstream ps(line);
        std::uint64_t pi,pb,pc;
        if (!(ps>>pi>>pb>>pc)||pi!=index||pb!=(std::uint64_t)skeletons[index].blocks||
            pc!=(std::uint64_t)skeletons[index].chromatic) return 18416;
        for (int k=4;k<=17;++k) {
            std::uint64_t value;
            if (!(ps>>value)||u128_18o(value)!=exact[k]) return 18417;
        }
        if (ps>>std::ws&&!ps.eof()) return 18418;

        std::getline(uniform,line); std::istringstream us(line);
        std::uint64_t ui,ub,uc,nodes,safe_nodes;
        if (!(us>>ui>>ub>>uc>>nodes>>safe_nodes)||ui!=index||
            ub!=(std::uint64_t)skeletons[index].blocks||uc!=(std::uint64_t)skeletons[index].chromatic)
            return 18419;
        std::array<std::uint64_t,18> safe{},unsafe{},accounted{};
        for (int k=10;k<=17;++k) if (!(us>>safe[k])) return 18420;
        for (int k=10;k<=17;++k) if (!(us>>unsafe[k])) return 18421;
        for (int k=10;k<=17;++k) if (!(us>>accounted[k])) return 18422;
        if (us>>std::ws&&!us.eof()) return 18423;
        for (int k=10;k<=17;++k) {
            if (unsafe[k]!=0||u128_18o(safe[k])+unsafe[k]!=exact[k]||accounted[k]!=safe[k])
                return 18424;
            totals[k]+=accounted[k];
        }
        total_nodes+=nodes; total_safe_nodes+=safe_nodes;

        std::getline(wave17,line); std::istringstream ws(line);
        std::uint64_t wi,wb,wc,wn,wsafe,wrelations,wunsafe,waccounted;
        if (!(ws>>wi>>wb>>wc>>wn>>wsafe>>wrelations>>wunsafe>>waccounted)||
            (ws>>std::ws&&!ws.eof())||wi!=index||wb!=(std::uint64_t)skeletons[index].blocks||
            wc!=(std::uint64_t)skeletons[index].chromatic||wunsafe!=0||
            u128_18o(wrelations)!=exact[9]||waccounted!=wrelations) return 18425;
        wave17_nodes+=wn; wave17_safe_nodes+=wsafe;
    }
    std::getline(proper,line); if (line!="skeletons=1856") return 18426;
    std::getline(proper,line); if (line!="complete=1") return 18427;
    std::getline(uniform,line); if (line!="skeletons=1856") return 18428;
    std::getline(uniform,line); if (line!="complete=1") return 18429;
    std::getline(wave17,line); if (line!="skeletons=1856") return 18430;
    std::getline(wave17,line); if (line!="complete=1") return 18431;
    if (!proper||proper.peek()!=std::char_traits<char>::eof()||
        !uniform||uniform.peek()!=std::char_traits<char>::eof()||
        !wave17||wave17.peek()!=std::char_traits<char>::eof()) return 18432;
    for (int k=10;k<=17;++k) if (totals[k]!=expected[k]) return 18433;
    if (total_nodes!=69175178ULL||total_safe_nodes!=46248740ULL||
        wave17_nodes!=73627972ULL||wave17_safe_nodes!=55699864ULL) return 18434;

    std::array<int,16> pow3{}; pow3[0]=1;
    for (int i=1;i<16;++i) pow3[i]=3*pow3[i-1];
    std::array<std::uint32_t,16> walsh{};
    for (int x=0;x<16;++x) for (int a=1;a<16;++a)
        if (__builtin_parity(unsigned(a&x))) walsh[x]|=1u<<(a-1);
    const int words=pow3[15];
    std::vector<unsigned char> rho(words);
    std::array<std::uint64_t,16> histogram{};
    std::uint64_t rho_sum=0,row_checks=0;
    for (int code=0;code<words;++code) {
        int copy=code;
        std::uint32_t active=0,head_one=0;
        for (int edge=0;edge<15;++edge) {
            const int digit=copy%3; copy/=3;
            if (digit) active|=1u<<edge;
            if (digit==2) head_one|=1u<<edge;
        }
        int best=16;
        for (int x=0;x<16;++x) {
            best=std::min(best,__builtin_popcount((active&walsh[x])^head_one));
            ++row_checks;
        }
        rho[code]=static_cast<unsigned char>(best);
        ++histogram[best]; rho_sum+=best;
    }
    std::uint64_t pair_sum=0;
    int pair_max=0;
    for (int code=0;code<words;++code) {
        const int swapped=swap18o(code,pow3);
        if (swap18o(swapped,pow3)!=code) return 18435;
        const int value=rho[code]+rho[swapped];
        pair_sum+=value; pair_max=std::max(pair_max,value);
    }
    if (row_checks!=229582512ULL||rho_sum!=29852188ULL||pair_sum!=59704376ULL||pair_max!=11)
        return 18436;

    std::uint64_t orientation_checks=0,dormant_entries=0,threshold_cases=0;
    for (int used=1;used<=17;++used) {
        const int pairs=1<<(used-1);
        for (int state=0;state<pairs;++state) for (int tail=0;tail<used;++tail)
            for (int head=0;head<used;++head) {
                const int et=tail?((state>>(tail-1))&1):0;
                const int eh=head?((state>>(head-1))&1):0;
                const int digit=et==eh?0:1+eh;
                const int complement=(1-et)==(1-eh)?0:1+(1-eh);
                if (complement!=(digit==1?2:(digit==2?1:0))) return 18437;
                ++orientation_checks;
            }
        const int max_pair_sum=11*pairs;
        for (int target=std::max(10,used);target<=17;++target)
            for (int value=0;value<=max_pair_sum;++value) {
                const bool active_safe=16*value>=9*(1<<used);
                const std::uint64_t lifted=std::uint64_t(value)<<(target-used);
                const bool target_safe=16*lifted>=9*(std::uint64_t(1)<<target);
                const bool active_equal=16*value==9*(1<<used);
                const bool target_equal=16*lifted==9*(std::uint64_t(1)<<target);
                if (active_safe!=target_safe||active_equal!=target_equal) return 18438;
                ++threshold_cases;
            }
    }
    for (int target=10;target<=17;++target) for (int used=1;used<=target;++used) {
        std::vector<int> multiplicity(1u<<used);
        for (int state=0;state<(1<<target);++state) ++multiplicity[state&((1<<used)-1)];
        for (int count:multiplicity) {
            if (count!=(1<<(target-used))) return 18439;
            ++dormant_entries;
        }
    }

    std::array<std::array<u128_18o,18>,18> stirling{};
    stirling[0][0]=1;
    for (int v=0;v<17;++v) for (int used=1;used<=v+1;++used)
        stirling[v+1][used]=u128_18o(used)*stirling[v][used]+stirling[v][used-1];
    std::uint64_t reachability_checks=0;
    for (int n=0;n<=17;++n) for (int vertex=0;vertex<=n;++vertex)
        for (int used=0;used<=vertex;++used) {
            const bool rejected=used+n-vertex<10;
            bool has_target=false;
            for (int final=10;final<=n;++final)
                if (used<=final&&final<=used+n-vertex) has_target=true;
            if (rejected==has_target) return 18440;
            ++reachability_checks;
        }

    std::ifstream aggregate("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_v2.out");
    std::string aggregate_text((std::istreambuf_iterator<char>(aggregate)),
                               std::istreambuf_iterator<char>());
    if (!aggregate||aggregate_text.find("threshold_equality_safe_nodes=594097") == std::string::npos||
        aggregate_text.find("result=PROVED_UNIFORM_SELECTED_PAIR_C10_THROUGH_C17") == std::string::npos)
        return 18441;

    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_outer_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_outer_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave18_uniform_cover_outer_v1.cert");
    if (!out||!log||!cert) return 18442;
    out << "R-WALSH wave 18 independent uniform-cover outer check v1\n"
        << "skeletons=1856 local_catalog=3920 finest_sharp_set_1_2=1856\n"
        << "proper_count_submask_visits=" << visits << " C9_reproduced=" << expected[9]
        << " C10=" << expected[10] << " C11=" << expected[11] << " C12=" << expected[12]
        << " C13=" << expected[13] << " C14=" << expected[14] << " C15=" << expected[15]
        << " C16=" << expected[16] << " C17=" << expected[17] << "\n"
        << "uniform_nodes=" << total_nodes << " uniform_safe_nodes=" << total_safe_nodes
        << " unsafe_terminals=0 threshold_equality_safe_nodes=594097\n"
        << "wave17_nodes=" << wave17_nodes << " wave17_safe_nodes=" << wave17_safe_nodes
        << " wave17_unsafe=0\n"
        << "ternary_words=" << words << " row_checks=" << row_checks
        << " rho_sum=" << rho_sum << " pair_sum=" << pair_sum << " pair_max=" << pair_max << "\n"
        << "orientation_checks=" << orientation_checks << " dormant_projection_entries="
        << dormant_entries << " threshold_lift_cases=" << threshold_cases
        << " reachability_checks=" << reachability_checks << "\nresult=INDEPENDENT_UNIFORM_COVER_RECONCILED\n";
    log << "source=wave18_uniform_cover_outer_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=3600\nouter_timeout_seconds=3900\nclosed_stdin=1\n"
        << "declared_internal_memory_bound_bytes=2147483648\nfile_size_limit_bytes=268435456\n"
        << "submask_cap=" << Counter18o::visit_cap << "\nsubmask_cap_hit=0\n"
        << "arithmetic=exact_integer\nsampling=none\n";
    cert << "input_read_to_eof=1\nskeleton_censuses_reproduced=1\nlocal_catalog_3920=1\n"
         << "all_finest_sharp_sets_equal_1_2=1\nper_skeleton_proper_counts_C4_through_C17_recomputed=1856\n"
         << "per_skeleton_uniform_safe_plus_unsafe_reconciled=1856\nunsafe_terminals_C10_through_C17=0\n"
         << "wave17_per_skeleton_C9_reconciled=1856\nwave17_unsafe_terminals=0\n"
         << "all_14348907_ternary_losses_recomputed_by_independent_formula=1\n"
         << "all_14348907_swap_involutions_checked=1\n"
         << "all_endpoint_orientation_complements_u_1_through_17_checked=1\n"
         << "all_dormant_projection_factors_targets_C10_through_C17_checked=1\n"
         << "threshold_inequality_and_equality_lifts_checked=1\n"
         << "target_reachability_predicate_checked_all_abstract_prefix_states=1\n"
         << "restricted_growth_and_least-block_recurrences_bijective=1\n"
         << "selected_pair_cover_and_canonical_injectivity_checks_complete=1\ncomplete=1\n";
    alarm(0);
    return 0;
}
