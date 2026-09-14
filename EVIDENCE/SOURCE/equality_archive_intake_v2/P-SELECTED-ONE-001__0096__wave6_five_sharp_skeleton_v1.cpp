#ifndef WAVE6_FIVE_DEPS_READY
#define WAVE6_SIX_MAIN wave6_six_sharp_skeleton_v1_main
#include "wave6_six_sharp_skeleton_v1.cpp"
#undef WAVE6_SIX_MAIN
#endif

using Normals5 = std::array<int, 5>;

struct SymmetryCaseSummary5 {
    int distinguished_normal = 0;
    int stabilizer_size = 0;
    int first_relation_orbits = 0;
    Normals5 traversal_order{};
};

static int normal_set_mask5(const Normals5& normals) {
    int mask = 0;
    for (int u : normals) mask |= 1 << (u - 1);
    return mask;
}

static std::vector<int> plane_orbit_representatives5(
    const Normals5& normals, const std::vector<const GlobalLinearMap*>& stabilizer) {
    std::set<int> remaining(normals.begin(), normals.end());
    std::vector<int> representatives;
    while (!remaining.empty()) {
        const int seed = *remaining.begin();
        std::set<int> orbit;
        for (const auto* map : stabilizer) orbit.insert(map->normal[seed]);
        int representative = 16;
        for (int value : orbit) {
            if (!remaining.count(value)) std::exit(400);
            representative = std::min(representative, value);
        }
        representatives.push_back(representative);
        for (int value : orbit) remaining.erase(value);
    }
    return representatives;
}

static Normals5 optimized_order5(int first, const Normals5& normals) {
    std::vector<int> rest;
    for (int u : normals) if (u != first) rest.push_back(u);
    std::sort(rest.begin(), rest.end());
    Normals5 best{};
    std::array<int, 4> best_coverage{};
    best_coverage.fill(-1);
    do {
        int covered = plane_label_mask_from_normal(first);
        std::array<int, 4> coverage{};
        for (int i = 0; i < 4; ++i) {
            const int next_mask = plane_label_mask_from_normal(rest[i]);
            coverage[i] = __builtin_popcount(static_cast<unsigned>(covered & next_mask));
            covered |= next_mask;
        }
        if (coverage > best_coverage) {
            best_coverage = coverage;
            best[0] = first;
            for (int i = 0; i < 4; ++i) best[i + 1] = rest[i];
        }
    } while (std::next_permutation(rest.begin(), rest.end()));
    return best;
}

static void prepare_traversal5(const Normals5& order) {
    for (int depth = 0; depth < 5; ++depth) selected_normals[depth] = order[depth];
    for (int depth = 0; depth < 5; ++depth) {
        selected_plane_masks[depth] = plane_label_mask_from_normal(selected_normals[depth]);
        mapped_catalogs[depth].clear();
        mapped_catalogs[depth].reserve(sharp_catalog.size());
        for (const auto& local : sharp_catalog) {
            mapped_catalogs[depth].push_back(map_relation_to_plane(local, selected_normals[depth]));
        }
        candidate_indexes[depth].clear();
        for (int index = 0; index < static_cast<int>(mapped_catalogs[depth].size()); ++index) {
            candidate_indexes[depth][relation_index_key(mapped_catalogs[depth][index], depth)]
                .push_back(index);
        }
    }
}

static void inspect_leaf5(const State& state) {
    ++current_result.leaves;
    for (int depth = 0; depth < 5; ++depth) {
        if (!sharp_catalog_set.count(induced_local_partition(state, selected_normals[depth]))) {
            std::cerr << "five-plane final induced-restriction failure\n";
            std::exit(401);
        }
    }
    std::array<int, 30> root_index{};
    root_index.fill(-1);
    int blocks = 0;
    for (int token = 0; token < 30; ++token) {
        const int r = root(state, token);
        if (root_index[r] < 0) root_index[r] = blocks++;
    }
    std::array<std::uint32_t, 30> block_conflicts{};
    for (int i = 0; i < 30; ++i) {
        for (int j = i + 1; j < 30; ++j) if ((state.forbidden[i] >> j) & 1u) {
            const int x = root_index[root(state, i)];
            const int y = root_index[root(state, j)];
            if (x == y) std::exit(402);
            block_conflicts[x] |= 1u << y;
            block_conflicts[y] |= 1u << x;
        }
    }
    int mergeable_pairs = 0;
    for (int x = 0; x < blocks; ++x) {
        for (int y = x + 1; y < blocks; ++y) {
            if (((block_conflicts[x] >> y) & 1u) == 0) ++mergeable_pairs;
        }
    }
    ++current_result.block_histogram[blocks];
    ++current_result.block_merge_histogram[{blocks, mergeable_pairs}];
}

static void search5(int depth, const State& state) {
    ++current_result.nodes[depth];
    if (depth == 5) {
        inspect_leaf5(state);
        return;
    }
    const std::string key = state_index_key(state, depth);
    const auto found = candidate_indexes[depth].find(key);
    if (found == candidate_indexes[depth].end()) return;
    for (int candidate_index : found->second) {
        State next;
        if (add_relation(state, mapped_catalogs[depth][candidate_index], next)) {
            search5(depth + 1, next);
        }
    }
}

static OrbitResult symmetry_reduced_orbit5(
    const Normals5& normals, const std::vector<GlobalLinearMap>& global_maps,
    std::vector<SymmetryCaseSummary5>& summaries, int& set_stabilizer_size,
    int& plane_orbit_count) {
    const int set_mask = normal_set_mask5(normals);
    std::vector<const GlobalLinearMap*> set_stabilizer;
    for (const auto& map : global_maps) {
        if (transformed_normal_set(set_mask, map) == set_mask) set_stabilizer.push_back(&map);
    }
    set_stabilizer_size = static_cast<int>(set_stabilizer.size());
    const auto plane_representatives = plane_orbit_representatives5(normals, set_stabilizer);
    plane_orbit_count = static_cast<int>(plane_representatives.size());
    current_result = OrbitResult{};
    for (int plane_normal : plane_representatives) {
        std::vector<const GlobalLinearMap*> fixed_plane_stabilizer;
        for (const auto* map : set_stabilizer) {
            if (map->normal[plane_normal] == plane_normal) fixed_plane_stabilizer.push_back(map);
        }
        const auto relation_representatives =
            first_relation_representatives(plane_normal, fixed_plane_stabilizer);
        const auto order = optimized_order5(plane_normal, normals);
        prepare_traversal5(order);
        summaries.push_back(SymmetryCaseSummary5{
            plane_normal, static_cast<int>(fixed_plane_stabilizer.size()),
            static_cast<int>(relation_representatives.size()), order
        });
        for (const auto& first_relation : relation_representatives) {
            ++current_result.nodes[0];
            State after_first;
            if (!add_relation(initial_state(), mapped_catalogs[0][catalog_index(first_relation)],
                              after_first)) std::exit(403);
            search5(1, after_first);
        }
    }
    return current_result;
}

static std::string order_string5(const Normals5& order) {
    std::ostringstream out;
    for (int i = 0; i < 5; ++i) {
        if (i) out << ',';
        out << order[i];
    }
    return out.str();
}

#ifndef WAVE6_FIVE_MAIN
#define WAVE6_FIVE_MAIN main
#endif

int WAVE6_FIVE_MAIN() {
    alarm(900);
    build_sharp_catalog();
    const auto global_maps = generate_global_maps();
    if (global_maps.size() != 20160 || sharp_catalog.size() != 3920) return 410;
    const std::array<Normals5, 4> representatives = {
        Normals5{1,2,3,4,5}, Normals5{1,2,3,4,8},
        Normals5{2,3,4,5,8}, Normals5{3,4,6,8,9}
    };
    std::array<OrbitResult, 4> results{};
    std::array<int, 4> set_stabilizer_sizes{};
    std::array<int, 4> plane_orbit_counts{};
    std::array<std::vector<SymmetryCaseSummary5>, 4> summaries{};
    for (int orbit = 0; orbit < 4; ++orbit) {
        results[orbit] = symmetry_reduced_orbit5(
            representatives[orbit], global_maps, summaries[orbit],
            set_stabilizer_sizes[orbit], plane_orbit_counts[orbit]);
        std::cout << "orbit=" << orbit + 1 << " cases=" << summaries[orbit].size()
                  << " leaves=" << results[orbit].leaves << "\n";
    }

    const std::string base = "EVIDENCE/R-WALSH-MAX/";
    std::ofstream out(base + "wave6_five_sharp_skeleton_v1.out");
    std::ofstream log(base + "wave6_five_sharp_skeleton_v1.log");
    std::ofstream cert(base + "wave6_five_sharp_skeleton_v1.cert");
    if (!out || !log || !cert) return 411;
    out << "R-WALSH wave 6 symmetry-reduced five-sharp gluing skeletons v1\n"
        << "GL42=" << global_maps.size() << " local_sharp_catalog=" << sharp_catalog.size()
        << " plane_set_orbits=4\n";
    std::uint64_t total_leaves = 0;
    int total_cases = 0;
    for (int orbit = 0; orbit < 4; ++orbit) {
        total_leaves += results[orbit].leaves;
        total_cases += summaries[orbit].size();
        out << "orbit=" << orbit + 1 << " set_stabilizer=" << set_stabilizer_sizes[orbit]
            << " distinguished_plane_orbits=" << plane_orbit_counts[orbit] << "\n";
        for (const auto& summary : summaries[orbit]) {
            out << "  distinguished_normal=" << summary.distinguished_normal
                << " fixed_plane_stabilizer=" << summary.stabilizer_size
                << " first_relation_orbits=" << summary.first_relation_orbits
                << " order=" << order_string5(summary.traversal_order) << "\n";
        }
        out << "  nodes=";
        for (int depth = 0; depth <= 5; ++depth) {
            if (depth) out << ',';
            out << depth << ':' << results[orbit].nodes[depth];
        }
        out << " leaves=" << results[orbit].leaves
            << " block_hist=" << integer_histogram(results[orbit].block_histogram)
            << " block_mergeable_hist=" << pair_histogram(results[orbit].block_merge_histogram)
            << "\n";
    }
    out << "symmetry_cases=" << total_cases << " total_skeleton_representatives=" << total_leaves
        << " result=COMPLETE_SYMMETRY_REDUCED_MINIMAL_GLUING_CENSUS\n";
    log << "source=wave6_five_sharp_skeleton_v1.cpp\n"
        << "encoder_dependencies=wave5_seven_sharp_skeleton_v1.cpp,wave5_seven_sharp_skeleton_v2.cpp,wave6_six_sharp_skeleton_v1.cpp\n"
        << "status=complete\ntimeout_seconds=900\nclosed_stdin=1\n"
        << "arithmetic=integer\nsampling=none\nGL42=" << global_maps.size()
        << "\nlocal_sharp_catalog=" << sharp_catalog.size()
        << "\nsymmetry_cases=" << total_cases
        << "\ntotal_skeleton_representatives=" << total_leaves << "\n";
    cert << "GL42_expected=20160\nGL42_observed=" << global_maps.size() << "\n"
        << "local_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size() << "\n"
        << "plane_set_orbits=4\n"
        << "first_relation_reduction=set_stabilizer fixing distinguished plane times affine reversal group\n"
        << "remaining_relations_unquotiented=1\n"
        << "transitive_closure_checked_at_each_extension=1\n"
        << "fresh_final_induced_restriction_check=1\n"
        << "symmetry_cases=" << total_cases
        << "\ntotal_skeleton_representatives=" << total_leaves << "\ncomplete=1\n";
    std::cout << "complete cases=" << total_cases
              << " skeleton_representatives=" << total_leaves << "\n";
    return 0;
}
