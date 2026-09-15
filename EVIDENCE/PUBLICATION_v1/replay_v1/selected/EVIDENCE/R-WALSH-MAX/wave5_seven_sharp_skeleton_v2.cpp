#define main wave5_unquotiented_v1_main
#include "wave5_seven_sharp_skeleton_v1.cpp"
#undef main

struct GlobalLinearMap {
    std::array<int, 16> label{};
    std::array<int, 16> normal{};
};

struct SymmetryCaseSummary {
    int distinguished_normal = 0;
    int stabilizer_size = 0;
    int first_relation_orbits = 0;
    std::array<int, 7> traversal_order{};
};

static std::vector<GlobalLinearMap> generate_global_maps() {
    std::vector<GlobalLinearMap> maps;
    for (int a = 1; a < 16; ++a) {
        for (int b = 1; b < 16; ++b) {
            if (gf2_rank({a, b}) != 2) continue;
            for (int c = 1; c < 16; ++c) {
                if (gf2_rank({a, b, c}) != 3) continue;
                for (int d = 1; d < 16; ++d) {
                    if (gf2_rank({a, b, c, d}) != 4) continue;
                    GlobalLinearMap map;
                    for (int x = 0; x < 16; ++x) {
                        map.label[x] = ((x & 1) ? a : 0) ^ ((x & 2) ? b : 0) ^
                                       ((x & 4) ? c : 0) ^ ((x & 8) ? d : 0);
                    }
                    for (int u = 0; u < 16; ++u) {
                        int image = -1;
                        for (int v = 0; v < 16; ++v) {
                            bool good = true;
                            for (int basis : {1, 2, 4, 8}) {
                                good &= parity(v & map.label[basis]) == parity(u & basis);
                            }
                            if (good) {
                                if (image >= 0) std::exit(20);
                                image = v;
                            }
                        }
                        if (image < 0) std::exit(21);
                        map.normal[u] = image;
                    }
                    maps.push_back(map);
                }
            }
        }
    }
    return maps;
}

static int normal_set_mask(const std::array<int, 7>& normals) {
    int mask = 0;
    for (int u : normals) mask |= 1 << (u - 1);
    return mask;
}

static int transformed_normal_set(int mask, const GlobalLinearMap& map) {
    int result = 0;
    for (int u = 1; u < 16; ++u) if ((mask >> (u - 1)) & 1) {
        result |= 1 << (map.normal[u] - 1);
    }
    return result;
}

static LocalPartition canonicalize_blocks(const LocalPartition& raw) {
    LocalPartition result{};
    std::array<unsigned char, 16> rename{};
    rename.fill(255);
    unsigned char next = 0;
    for (int i = 0; i < 14; ++i) {
        if (rename[raw[i]] == 255) rename[raw[i]] = next++;
        result[i] = rename[raw[i]];
    }
    return result;
}

static LocalPartition transform_local_relation(
    const LocalPartition& relation, int plane_normal, const GlobalLinearMap& map,
    int z, int epsilon) {
    if (map.normal[plane_normal] != plane_normal) std::exit(22);
    const auto coordinates = plane_coordinate_map(plane_normal);
    std::array<int, 16> inverse_coordinates{};
    inverse_coordinates.fill(-1);
    for (int local = 1; local < 8; ++local) inverse_coordinates[coordinates[local]] = local;
    LocalPartition raw{};
    raw.fill(255);
    for (int local = 1; local < 8; ++local) {
        const int old_label = coordinates[local];
        const int new_label = map.label[old_label];
        const int new_local = inverse_coordinates[new_label];
        if (new_local < 1) std::exit(23);
        const int reversal = parity(new_label & z) ^ epsilon;
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            raw[2 * (new_local - 1) + (endpoint ^ reversal)] =
                relation[2 * (local - 1) + endpoint];
        }
    }
    for (unsigned char x : raw) if (x == 255) std::exit(24);
    return canonicalize_blocks(raw);
}

static std::vector<int> plane_orbit_representatives(
    const std::array<int, 7>& normals, const std::vector<const GlobalLinearMap*>& stabilizer) {
    std::set<int> remaining(normals.begin(), normals.end());
    std::vector<int> representatives;
    while (!remaining.empty()) {
        const int seed = *remaining.begin();
        std::set<int> orbit;
        for (const auto* map : stabilizer) orbit.insert(map->normal[seed]);
        int representative = 16;
        for (int value : orbit) {
            if (!remaining.count(value)) std::exit(25);
            representative = std::min(representative, value);
        }
        representatives.push_back(representative);
        for (int value : orbit) remaining.erase(value);
    }
    return representatives;
}

static std::vector<LocalPartition> first_relation_representatives(
    int plane_normal, const std::vector<const GlobalLinearMap*>& plane_stabilizer) {
    std::set<LocalPartition> remaining(sharp_catalog.begin(), sharp_catalog.end());
    std::vector<LocalPartition> representatives;
    while (!remaining.empty()) {
        const LocalPartition seed = *remaining.begin();
        std::set<LocalPartition> orbit;
        for (const auto* map : plane_stabilizer) {
            for (int z = 0; z < 16; ++z) {
                for (int epsilon = 0; epsilon < 2; ++epsilon) {
                    const LocalPartition image =
                        transform_local_relation(seed, plane_normal, *map, z, epsilon);
                    if (!sharp_catalog_set.count(image)) {
                        std::cerr << "sharp catalog not invariant under proved symmetry\n";
                        std::exit(26);
                    }
                    orbit.insert(image);
                }
            }
        }
        const LocalPartition representative = *orbit.begin();
        representatives.push_back(representative);
        for (const auto& image : orbit) remaining.erase(image);
    }
    return representatives;
}

static int plane_label_mask_from_normal(int normal) {
    int mask = 0;
    for (int a = 1; a < 16; ++a) if (!parity(a & normal)) mask |= 1 << (a - 1);
    return mask;
}

static std::array<int, 7> optimized_order(int first, const std::array<int, 7>& normals) {
    std::vector<int> rest;
    for (int u : normals) if (u != first) rest.push_back(u);
    std::sort(rest.begin(), rest.end());
    std::array<int, 7> best{};
    std::array<int, 6> best_coverage{};
    best_coverage.fill(-1);
    do {
        int covered = plane_label_mask_from_normal(first);
        std::array<int, 6> coverage{};
        for (int i = 0; i < 6; ++i) {
            const int next_mask = plane_label_mask_from_normal(rest[i]);
            coverage[i] = __builtin_popcount(static_cast<unsigned>(covered & next_mask));
            covered |= next_mask;
        }
        if (coverage > best_coverage) {
            best_coverage = coverage;
            best[0] = first;
            for (int i = 0; i < 6; ++i) best[i + 1] = rest[i];
        }
    } while (std::next_permutation(rest.begin(), rest.end()));
    return best;
}

static void prepare_traversal(const std::array<int, 7>& order) {
    selected_normals = order;
    for (int depth = 0; depth < 7; ++depth) {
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

static int catalog_index(const LocalPartition& relation) {
    const auto found = std::lower_bound(sharp_catalog.begin(), sharp_catalog.end(), relation);
    if (found == sharp_catalog.end() || *found != relation) std::exit(27);
    return static_cast<int>(found - sharp_catalog.begin());
}

static OrbitResult symmetry_reduced_orbit(
    const std::array<int, 7>& normals, const std::vector<GlobalLinearMap>& global_maps,
    std::vector<SymmetryCaseSummary>& summaries, int& set_stabilizer_size,
    int& plane_orbit_count) {
    const int set_mask = normal_set_mask(normals);
    std::vector<const GlobalLinearMap*> set_stabilizer;
    for (const auto& map : global_maps) {
        if (transformed_normal_set(set_mask, map) == set_mask) set_stabilizer.push_back(&map);
    }
    set_stabilizer_size = static_cast<int>(set_stabilizer.size());
    const auto plane_representatives = plane_orbit_representatives(normals, set_stabilizer);
    plane_orbit_count = static_cast<int>(plane_representatives.size());
    current_result = OrbitResult{};

    for (int plane_normal : plane_representatives) {
        std::vector<const GlobalLinearMap*> fixed_plane_stabilizer;
        for (const auto* map : set_stabilizer) {
            if (map->normal[plane_normal] == plane_normal) fixed_plane_stabilizer.push_back(map);
        }
        const auto relation_representatives =
            first_relation_representatives(plane_normal, fixed_plane_stabilizer);
        const auto order = optimized_order(plane_normal, normals);
        prepare_traversal(order);

        SymmetryCaseSummary summary;
        summary.distinguished_normal = plane_normal;
        summary.stabilizer_size = static_cast<int>(fixed_plane_stabilizer.size());
        summary.first_relation_orbits = static_cast<int>(relation_representatives.size());
        summary.traversal_order = order;
        summaries.push_back(summary);

        for (const auto& first_relation : relation_representatives) {
            ++current_result.nodes[0];
            const int index = catalog_index(first_relation);
            State after_first;
            if (!add_relation(initial_state(), mapped_catalogs[0][index], after_first)) std::exit(28);
            search(1, after_first);
        }
    }
    return current_result;
}

static std::string order_string(const std::array<int, 7>& order) {
    std::ostringstream out;
    for (int i = 0; i < 7; ++i) {
        if (i) out << ',';
        out << order[i];
    }
    return out.str();
}

#ifndef WAVE5_V2_MAIN
#define WAVE5_V2_MAIN main
#endif

int WAVE5_V2_MAIN() {
    alarm(900);
    build_sharp_catalog();
    const auto global_maps = generate_global_maps();
    if (global_maps.size() != 20160) {
        std::cerr << "GL(4,2) count failure\n";
        return 30;
    }
    const std::array<std::array<int, 7>, 6> representatives = {
        std::array<int,7>{1,2,3,4,5,6,7},
        std::array<int,7>{1,2,3,4,5,6,8},
        std::array<int,7>{1,2,3,4,5,8,9},
        std::array<int,7>{1,2,3,4,6,8,9},
        std::array<int,7>{2,3,4,5,6,8,9},
        std::array<int,7>{4,5,6,7,8,9,10}
    };

    std::array<OrbitResult, 6> results{};
    std::array<int, 6> set_stabilizer_sizes{};
    std::array<int, 6> plane_orbit_counts{};
    std::array<std::vector<SymmetryCaseSummary>, 6> summaries{};
    for (int orbit = 0; orbit < 6; ++orbit) {
        results[orbit] = symmetry_reduced_orbit(
            representatives[orbit], global_maps, summaries[orbit],
            set_stabilizer_sizes[orbit], plane_orbit_counts[orbit]);
        std::cout << "orbit=" << orbit + 1 << " cases=" << summaries[orbit].size()
                  << " leaves=" << results[orbit].leaves << "\n";
    }

    const std::string base = "EVIDENCE/R-WALSH-MAX/";
    std::ofstream out(base + "wave5_seven_sharp_skeleton_v2.out");
    std::ofstream log(base + "wave5_seven_sharp_skeleton_v2.log");
    std::ofstream cert(base + "wave5_seven_sharp_skeleton_v2.cert");
    if (!out || !log || !cert) return 31;
    out << "R-WALSH wave 5 symmetry-reduced seven-sharp gluing skeletons v2\n"
        << "GL42=" << global_maps.size() << " local_sharp_catalog=" << sharp_catalog.size()
        << " plane_set_orbits=6\n";
    std::uint64_t total_leaves = 0;
    int total_cases = 0;
    for (int orbit = 0; orbit < 6; ++orbit) {
        total_leaves += results[orbit].leaves;
        total_cases += static_cast<int>(summaries[orbit].size());
        out << "orbit=" << orbit + 1 << " set_stabilizer=" << set_stabilizer_sizes[orbit]
            << " distinguished_plane_orbits=" << plane_orbit_counts[orbit] << "\n";
        for (const auto& summary : summaries[orbit]) {
            out << "  distinguished_normal=" << summary.distinguished_normal
                << " fixed_plane_stabilizer=" << summary.stabilizer_size
                << " first_relation_orbits=" << summary.first_relation_orbits
                << " order=" << order_string(summary.traversal_order) << "\n";
        }
        out << "  nodes=";
        for (int depth = 0; depth <= 7; ++depth) {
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
    log << "source=wave5_seven_sharp_skeleton_v2.cpp\n"
        << "encoder_dependency=wave5_seven_sharp_skeleton_v1.cpp\nstatus=complete\n"
        << "timeout_seconds=900\narithmetic=integer\nsampling=none\n"
        << "GL42=" << global_maps.size() << "\nlocal_sharp_catalog=" << sharp_catalog.size()
        << "\nsymmetry_cases=" << total_cases << "\ntotal_skeleton_representatives="
        << total_leaves << "\n";
    cert << "GL42_expected=20160\nGL42_observed=" << global_maps.size() << "\n"
        << "local_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size() << "\n"
        << "plane_set_orbits=6\n"
        << "first_relation_reduction=set_stabilizer fixing distinguished plane times affine reversal group\n"
        << "remaining_relations_unquotiented=1\n"
        << "transitive_closure_checked_at_each_extension=1\n"
        << "fresh_final_induced_restriction_check=1\n"
        << "symmetry_cases=" << total_cases << "\ntotal_skeleton_representatives="
        << total_leaves << "\ncomplete=1\n";
    std::cout << "complete cases=" << total_cases << " skeleton_representatives="
              << total_leaves << "\n";
    return 0;
}
