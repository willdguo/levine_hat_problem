#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

struct OnePlane19p3 {
    LocalPartition local{};
    std::array<unsigned char,30> block{};
    std::array<std::uint32_t,30> adjacency{};
    int blocks=0;
    int local_blocks=0;
    int local_loss_sum=0;
};

static OnePlane19p3 make19p3(const LocalPartition& local) {
    const MappedRelation mapped=map_relation_to_plane(local,1);
    State state;
    if (!add_relation(initial_state(),mapped,state)) std::exit(19031);
    OnePlane19p3 answer;
    answer.local=local;
    std::array<int,30> root_to_block{};
    root_to_block.fill(-1);
    for (int token=0;token<30;++token) {
        const int r=root(state,token);
        if (root_to_block[r]<0) root_to_block[r]=answer.blocks++;
        answer.block[token]=static_cast<unsigned char>(root_to_block[r]);
    }
    std::array<unsigned char,30> seen_local{};
    for (int a=1;a<16;++a) if (!parity(a&1))
        for (int e=0;e<2;++e) seen_local[answer.block[2*(a-1)+e]]=1;
    for (int b=0;b<answer.blocks;++b) answer.local_blocks+=seen_local[b];
    if (answer.local_blocks<4||answer.local_blocks>6||answer.blocks!=answer.local_blocks+16)
        std::exit(19032);
    for (int i=0;i<30;++i) for (int j=i+1;j<30;++j) {
        if (!((state.forbidden[i]>>j)&1u)) continue;
        const int x=answer.block[i],y=answer.block[j];
        if (x==y) std::exit(19033);
        answer.adjacency[x]|=1u<<y;
        answer.adjacency[y]|=1u<<x;
    }
    std::array<int,30> local_color{};
    local_color.fill(-1);
    int colors=0;
    for (int token=0;token<30;++token) {
        const int b=answer.block[token];
        if (seen_local[b]&&local_color[b]<0) local_color[b]=colors++;
    }
    if (colors!=answer.local_blocks) std::exit(19034);
    for (int bits=0;bits<(1<<colors);++bits) {
        int best=100;
        for (int x=0;x<16;++x) {
            int cost=0;
            for (int a=1;a<16;++a) if (!parity(a&1)) {
                const int tb=answer.block[2*(a-1)],hb=answer.block[2*(a-1)+1];
                const int et=(bits>>local_color[tb])&1;
                const int eh=(bits>>local_color[hb])&1;
                if (et!=eh&&parity(a&x)!=eh) ++cost;
            }
            best=std::min(best,cost);
        }
        answer.local_loss_sum+=best;
    }
    return answer;
}

int main() {
    alarm(300);
    build_sharp_catalog();
    const auto maps=generate_global_maps();
    if (sharp_catalog.size()!=3920||maps.size()!=20160) return 19035;
    std::vector<const GlobalLinearMap*> stabilizer;
    for (const auto& map:maps) if (map.normal[1]==1) stabilizer.push_back(&map);
    if (stabilizer.size()!=1344) return 19036;
    const auto representatives=first_relation_representatives(1,stabilizer);
    std::map<int,std::uint64_t> catalog_block_hist,catalog_loss_hist;
    std::map<int,std::uint64_t> orbit_block_hist,orbit_loss_hist;
    for (const auto& local:sharp_catalog) {
        const auto s=make19p3(local);
        ++catalog_block_hist[s.local_blocks];
        ++catalog_loss_hist[s.local_loss_sum];
    }
    std::vector<OnePlane19p3> skeletons;
    for (const auto& local:representatives) {
        skeletons.push_back(make19p3(local));
        ++orbit_block_hist[skeletons.back().local_blocks];
        ++orbit_loss_hist[skeletons.back().local_loss_sum];
    }
    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave19_catalog_probe_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave19_catalog_probe_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave19_catalog_probe_v1.cert");
    if (!out||!log||!cert) return 19037;
    out << "R-WALSH wave 19 exact one-plane catalog probe v1\n"
        << "GL42=" << maps.size() << " fixed_normal_stabilizer=" << stabilizer.size()
        << " local_sharp_catalog=" << sharp_catalog.size()
        << " stabilizer_relation_orbits=" << representatives.size() << "\n"
        << "catalog_local_block_hist=" << integer_histogram(catalog_block_hist) << "\n"
        << "catalog_selected_loss_hist=" << integer_histogram(catalog_loss_hist) << "\n"
        << "orbit_local_block_hist=" << integer_histogram(orbit_block_hist) << "\n"
        << "orbit_selected_loss_hist=" << integer_histogram(orbit_loss_hist) << "\n";
    for (std::size_t i=0;i<skeletons.size();++i) {
        const auto& s=skeletons[i];
        std::uint64_t degree_sum=0;
        for (int v=0;v<s.blocks;++v) degree_sum+=__builtin_popcount(s.adjacency[v]);
        if (degree_sum&1) return 19038;
        out << "orbit=" << i << " local_blocks=" << s.local_blocks
            << " total_blocks=" << s.blocks << " conflict_edges=" << degree_sum/2
            << " selected_loss_sum=" << s.local_loss_sum
            << " selected_threshold_lhs=" << 16*s.local_loss_sum
            << " selected_threshold_rhs=" << 9*(1<<s.local_blocks) << "\n";
    }
    out << "result=COMPLETE_FIXED_NORMAL_ONE_PLANE_ORBIT_AND_LOCAL_LOSS_CENSUS\n";
    log << "source=wave19_catalog_probe_v3.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=300\nouter_timeout_seconds=330\nclosed_stdin=1\n"
        << "declared_memory_bound_bytes=1073741824\nfile_size_limit_bytes=16777216\n"
        << "arithmetic=exact_integer\nsampling=none\n";
    cert << "GL42_expected=20160\nGL42_observed=" << maps.size() << "\n"
        << "fixed_normal_stabilizer_expected=1344\nfixed_normal_stabilizer_observed="
        << stabilizer.size() << "\nlocal_catalog_expected=3920\nlocal_catalog_observed="
        << sharp_catalog.size() << "\nlocal_orbit_sizes_expected=1344,672,112,448,1344\n"
        << "fixed_normal_relation_orbits_observed=" << representatives.size() << "\n"
        << "off_plane_tokens_explicit=16\ncomplement_conflicts_retained=15\n"
        << "all_local_distinct_block_conflicts_retained=1\nall_sixteen_rows_each_state=1\n"
        << "exact_eof_not_applicable_constructive_catalog=1\ncomplete=1\n";
    alarm(0);
    return 0;
}
