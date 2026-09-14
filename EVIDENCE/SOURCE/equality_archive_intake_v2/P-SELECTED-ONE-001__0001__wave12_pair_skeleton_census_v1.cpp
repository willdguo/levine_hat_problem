#define WAVE7_FOUR_MAIN wave7_four_sharp_skeleton_v1_main
#include "wave7_four_sharp_skeleton_v1.cpp"
#undef WAVE7_FOUR_MAIN

#include <limits>

using Normals2 = std::array<int, 2>;

struct PairSkeleton {
    LogicalStateKey4 key{};
    std::array<unsigned char, 30> block{};
    std::array<std::uint32_t, 30> adjacency{};
    unsigned char blocks = 0;
    unsigned char chromatic = 0;
    unsigned char finest_sharp_count = 0;
};

static constexpr std::uint64_t pair_skeleton_cap = 2000000;
static std::unordered_set<LogicalStateKey4, LogicalStateHash4> pair_seen;
static std::vector<PairSkeleton> pair_skeletons;
static std::uint64_t raw_second_candidates = 0;
static std::uint64_t compatible_pairs = 0;
static std::uint64_t duplicate_skeletons = 0;

static LocalPartition induced_pair_partition(
    const std::array<unsigned char, 30>& relation, int normal) {
    const auto coordinates = plane_coordinate_map(normal);
    LocalPartition local{};
    std::array<int, 30> rename{};
    rename.fill(-1);
    int next = 0;
    for (int local_label = 1; local_label < 8; ++local_label) {
        const int global_label = coordinates[local_label];
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            const int token = 2 * (global_label - 1) + endpoint;
            const int old = relation[token];
            if (rename[old] < 0) rename[old] = next++;
            local[2 * (local_label - 1) + endpoint] =
                static_cast<unsigned char>(rename[old]);
        }
    }
    return local;
}

static int pair_sharp_count(const std::array<unsigned char, 30>& relation) {
    int result = 0;
    for (int normal = 1; normal < 16; ++normal) {
        result += sharp_catalog_set.count(induced_pair_partition(relation, normal));
    }
    return result;
}

static int saturation_degree(
    int vertex, const std::array<std::uint32_t, 30>& adjacency,
    const std::array<int, 30>& color, int n) {
    std::uint32_t mask = 0;
    for (int other = 0; other < n; ++other) {
        if (((adjacency[vertex] >> other) & 1u) && color[other] >= 0) {
            mask |= 1u << color[other];
        }
    }
    return __builtin_popcount(mask);
}

static int select_dsatur_vertex(
    const std::array<std::uint32_t, 30>& adjacency,
    const std::array<int, 30>& color, int n) {
    int best = -1, best_saturation = -1, best_degree = -1;
    for (int vertex = 0; vertex < n; ++vertex) {
        if (color[vertex] >= 0) continue;
        const int saturation = saturation_degree(vertex, adjacency, color, n);
        const int degree = __builtin_popcount(adjacency[vertex]);
        if (saturation > best_saturation ||
            (saturation == best_saturation && degree > best_degree) ||
            (saturation == best_saturation && degree == best_degree && vertex < best)) {
            best = vertex;
            best_saturation = saturation;
            best_degree = degree;
        }
    }
    return best;
}

static int greedy_coloring_upper(
    const std::array<std::uint32_t, 30>& adjacency, int n) {
    std::array<int, 30> color{};
    color.fill(-1);
    int used = 0;
    for (int step = 0; step < n; ++step) {
        const int vertex = select_dsatur_vertex(adjacency, color, n);
        std::uint32_t forbidden_colors = 0;
        for (int other = 0; other < n; ++other) {
            if (((adjacency[vertex] >> other) & 1u) && color[other] >= 0) {
                forbidden_colors |= 1u << color[other];
            }
        }
        int chosen = 0;
        while ((forbidden_colors >> chosen) & 1u) ++chosen;
        color[vertex] = chosen;
        used = std::max(used, chosen + 1);
    }
    return used;
}

static void exact_coloring_search(
    const std::array<std::uint32_t, 30>& adjacency, int n,
    std::array<int, 30>& color, int colored, int used, int& best) {
    if (used >= best) return;
    if (colored == n) {
        best = used;
        return;
    }
    const int vertex = select_dsatur_vertex(adjacency, color, n);
    std::uint32_t forbidden_colors = 0;
    for (int other = 0; other < n; ++other) {
        if (((adjacency[vertex] >> other) & 1u) && color[other] >= 0) {
            forbidden_colors |= 1u << color[other];
        }
    }
    for (int candidate = 0; candidate < used; ++candidate) {
        if ((forbidden_colors >> candidate) & 1u) continue;
        color[vertex] = candidate;
        exact_coloring_search(adjacency, n, color, colored + 1, used, best);
        color[vertex] = -1;
    }
    if (used + 1 < best) {
        color[vertex] = used;
        exact_coloring_search(adjacency, n, color, colored + 1, used + 1, best);
        color[vertex] = -1;
    }
}

static int exact_chromatic_number(
    const std::array<std::uint32_t, 30>& adjacency, int n) {
    if (n == 0) return 0;
    int best = greedy_coloring_upper(adjacency, n);
    std::array<int, 30> color{};
    color.fill(-1);
    exact_coloring_search(adjacency, n, color, 0, 0, best);
    return best;
}

static PairSkeleton canonical_pair_skeleton(const State& state) {
    PairSkeleton result;
    result.key = logical_state_key4(state);
    std::array<int, 30> root_to_block{};
    root_to_block.fill(-1);
    int blocks = 0;
    for (int token = 0; token < 30; ++token) {
        const int r = root(state, token);
        if (root_to_block[r] < 0) root_to_block[r] = blocks++;
        result.block[token] = static_cast<unsigned char>(root_to_block[r]);
    }
    for (int i = 0; i < 30; ++i) {
        for (int j = i + 1; j < 30; ++j) {
            if (((state.forbidden[i] >> j) & 1u) == 0) continue;
            const int x = result.block[i], y = result.block[j];
            if (x == y) std::exit(1201);
            result.adjacency[x] |= 1u << y;
            result.adjacency[y] |= 1u << x;
        }
    }
    result.blocks = static_cast<unsigned char>(blocks);
    result.chromatic = static_cast<unsigned char>(
        exact_chromatic_number(result.adjacency, blocks));
    result.finest_sharp_count = static_cast<unsigned char>(pair_sharp_count(result.block));
    if (result.finest_sharp_count < 2) std::exit(1202);
    return result;
}

static void inspect_pair_leaf(const State& state) {
    for (int depth = 0; depth < 2; ++depth) {
        if (!sharp_catalog_set.count(induced_local_partition(state, selected_normals[depth]))) {
            std::exit(1203);
        }
    }
    ++compatible_pairs;
    const auto key = logical_state_key4(state);
    if (!pair_seen.insert(key).second) {
        ++duplicate_skeletons;
        return;
    }
    if (pair_seen.size() > pair_skeleton_cap) std::exit(1204);
    pair_skeletons.push_back(canonical_pair_skeleton(state));
}

static void prepare_pair_traversal() {
    selected_normals[0] = 1;
    selected_normals[1] = 2;
    for (int depth = 0; depth < 2; ++depth) {
        selected_plane_masks[depth] = plane_label_mask_from_normal(selected_normals[depth]);
        mapped_catalogs[depth].clear();
        mapped_catalogs[depth].reserve(sharp_catalog.size());
        for (const auto& local : sharp_catalog) {
            mapped_catalogs[depth].push_back(
                map_relation_to_plane(local, selected_normals[depth]));
        }
        candidate_indexes[depth].clear();
        for (int index = 0; index < static_cast<int>(mapped_catalogs[depth].size()); ++index) {
            candidate_indexes[depth][relation_index_key(mapped_catalogs[depth][index], depth)]
                .push_back(index);
        }
    }
}

struct LossNumerators {
    std::uint64_t ceiling = 0;
    std::uint64_t global = 0;
    std::map<int, std::uint64_t> ceiling_histogram;
    std::map<int, std::uint64_t> global_histogram;
};

static LossNumerators evaluate_relation(
    const std::array<unsigned char, 30>& relation, int classes) {
    LossNumerators result;
    if (classes >= 31) std::exit(1205);
    const std::uint32_t states = 1u << classes;
    for (std::uint32_t state = 0; state < states; ++state) {
        int global_loss = 100;
        for (int x = 0; x < 16; ++x) {
            int loss = 0;
            for (int a = 1; a < 16; ++a) {
                const int tail = relation[2 * (a - 1)];
                const int head = relation[2 * (a - 1) + 1];
                const int et = (state >> tail) & 1u;
                const int eh = (state >> head) & 1u;
                loss += et != eh && parity(a & x) != eh;
            }
            global_loss = std::min(global_loss, loss);
        }
        int restricted_sum = 0;
        for (int normal = 1; normal < 16; ++normal) {
            int local_loss = 100;
            for (int x = 0; x < 16; ++x) {
                int loss = 0;
                for (int a = 1; a < 16; ++a) {
                    if (parity(a & normal)) continue;
                    const int tail = relation[2 * (a - 1)];
                    const int head = relation[2 * (a - 1) + 1];
                    const int et = (state >> tail) & 1u;
                    const int eh = (state >> head) & 1u;
                    loss += et != eh && parity(a & x) != eh;
                }
                local_loss = std::min(local_loss, loss);
            }
            restricted_sum += local_loss;
        }
        if (restricted_sum > 7 * global_loss) std::exit(1206);
        const int ceiling = (restricted_sum + 6) / 7;
        if (ceiling > global_loss) std::exit(1207);
        result.ceiling += ceiling;
        result.global += global_loss;
        ++result.ceiling_histogram[ceiling];
        ++result.global_histogram[global_loss];
    }
    return result;
}

static std::string relation_string(const std::array<unsigned char, 30>& relation) {
    std::ostringstream out;
    for (int a = 1; a < 16; ++a) {
        if (a > 1) out << ' ';
        out << a << ':' << int(relation[2 * (a - 1)]) << '>'
            << int(relation[2 * (a - 1) + 1]);
    }
    return out.str();
}

int main() {
    alarm(600);
    build_sharp_catalog();
    const auto global_maps = generate_global_maps();
    if (global_maps.size() != 20160 || sharp_catalog.size() != 3920) return 1210;

    std::set<int> pair_orbit;
    const int representative_mask = (1 << 0) | (1 << 1);
    for (const auto& map : global_maps) {
        pair_orbit.insert(transformed_normal_set(representative_mask, map));
    }
    if (pair_orbit.size() != 105) return 1211;
    std::vector<const GlobalLinearMap*> pair_stabilizer;
    for (const auto& map : global_maps) {
        if (transformed_normal_set(representative_mask, map) == representative_mask) {
            pair_stabilizer.push_back(&map);
        }
    }
    std::set<int> selected_plane_orbit;
    for (const auto* map : pair_stabilizer) selected_plane_orbit.insert(map->normal[1]);
    if (pair_stabilizer.size() != 192 || selected_plane_orbit != std::set<int>({1, 2})) {
        return 1212;
    }
    std::vector<const GlobalLinearMap*> fixed_first;
    for (const auto* map : pair_stabilizer) {
        if (map->normal[1] == 1) fixed_first.push_back(map);
    }
    if (fixed_first.size() != 96) return 1213;

    prepare_pair_traversal();
    const auto first_relations = first_relation_representatives(1, fixed_first);
    pair_seen.reserve(131072);
    pair_skeletons.reserve(131072);
    for (const auto& first_relation : first_relations) {
        State after_first;
        if (!add_relation(initial_state(), mapped_catalogs[0][catalog_index(first_relation)],
                          after_first)) return 1214;
        const std::string key = state_index_key(after_first, 1);
        const auto found = candidate_indexes[1].find(key);
        if (found == candidate_indexes[1].end()) continue;
        raw_second_candidates += found->second.size();
        for (int candidate : found->second) {
            State leaf;
            if (add_relation(after_first, mapped_catalogs[1][candidate], leaf)) {
                inspect_pair_leaf(leaf);
            }
        }
    }

    std::sort(pair_skeletons.begin(), pair_skeletons.end(),
              [](const PairSkeleton& x, const PairSkeleton& y) {
                  return x.key.words < y.key.words;
              });
    std::map<int, std::uint64_t> block_histogram;
    std::map<int, std::uint64_t> chromatic_histogram;
    std::map<std::pair<int, int>, std::uint64_t> chromatic_block_histogram;
    std::map<int, std::uint64_t> finest_sharp_histogram;
    std::map<int, std::uint64_t> finest_exact_two_block_histogram;
    int maximum_blocks = 0;
    int minimum_chromatic = 30;
    for (const auto& skeleton : pair_skeletons) {
        ++block_histogram[skeleton.blocks];
        ++chromatic_histogram[skeleton.chromatic];
        ++chromatic_block_histogram[{skeleton.chromatic, skeleton.blocks}];
        ++finest_sharp_histogram[skeleton.finest_sharp_count];
        if (skeleton.finest_sharp_count == 2) {
            ++finest_exact_two_block_histogram[skeleton.blocks];
        }
        maximum_blocks = std::max(maximum_blocks, int(skeleton.blocks));
        minimum_chromatic = std::min(minimum_chromatic, int(skeleton.chromatic));
    }

    std::map<int, std::uint64_t> two_class_sharp_histogram;
    std::array<unsigned char, 30> two_class_witness{};
    bool have_two_class_witness = false;
    for (std::uint32_t orientation = 0; orientation < (1u << 14); ++orientation) {
        std::array<unsigned char, 30> relation{};
        relation[0] = 0;
        relation[1] = 1;
        for (int a = 2; a < 16; ++a) {
            const int tail = (orientation >> (a - 2)) & 1u;
            relation[2 * (a - 1)] = static_cast<unsigned char>(tail);
            relation[2 * (a - 1) + 1] = static_cast<unsigned char>(1 - tail);
        }
        const int sharp = pair_sharp_count(relation);
        ++two_class_sharp_histogram[sharp];
        if (sharp == 2 && !have_two_class_witness) {
            two_class_witness = relation;
            have_two_class_witness = true;
        }
    }
    LossNumerators two_class_loss;
    if (have_two_class_witness) {
        two_class_loss = evaluate_relation(two_class_witness, 2);
    }

    const std::string base = "EVIDENCE/R-WALSH-MAX/";
    const std::string binary_path = base + "wave12_pair_skeletons_v1.bin";
    {
        std::ofstream binary(binary_path, std::ios::binary);
        if (!binary) return 1216;
        const std::uint64_t magic = 0x5731325041495231ULL;
        const std::uint64_t count = pair_skeletons.size();
        binary.write(reinterpret_cast<const char*>(&magic), sizeof(magic));
        binary.write(reinterpret_cast<const char*>(&count), sizeof(count));
        for (const auto& skeleton : pair_skeletons) {
            binary.write(reinterpret_cast<const char*>(skeleton.block.data()), 30);
            binary.write(reinterpret_cast<const char*>(skeleton.adjacency.data()),
                         30 * sizeof(std::uint32_t));
            binary.put(static_cast<char>(skeleton.blocks));
            binary.put(static_cast<char>(skeleton.chromatic));
            binary.put(static_cast<char>(skeleton.finest_sharp_count));
        }
        if (!binary) return 1217;
    }
    {
        std::ifstream binary(binary_path, std::ios::binary);
        if (!binary) return 1218;
        std::uint64_t magic = 0, count = 0;
        binary.read(reinterpret_cast<char*>(&magic), sizeof(magic));
        binary.read(reinterpret_cast<char*>(&count), sizeof(count));
        if (magic != 0x5731325041495231ULL || count != pair_skeletons.size()) return 1219;
        for (const auto& expected : pair_skeletons) {
            PairSkeleton observed;
            binary.read(reinterpret_cast<char*>(observed.block.data()), 30);
            binary.read(reinterpret_cast<char*>(observed.adjacency.data()),
                        30 * sizeof(std::uint32_t));
            observed.blocks = static_cast<unsigned char>(binary.get());
            observed.chromatic = static_cast<unsigned char>(binary.get());
            observed.finest_sharp_count = static_cast<unsigned char>(binary.get());
            if (observed.block != expected.block || observed.adjacency != expected.adjacency ||
                observed.blocks != expected.blocks || observed.chromatic != expected.chromatic ||
                observed.finest_sharp_count != expected.finest_sharp_count) return 1220;
        }
        if (binary.peek() != std::char_traits<char>::eof()) return 1221;
    }

    std::ofstream out(base + "wave12_pair_skeleton_census_v1.out");
    std::ofstream log(base + "wave12_pair_skeleton_census_v1.log");
    std::ofstream cert(base + "wave12_pair_skeleton_census_v1.cert");
    std::ofstream witness(base + "wave12_two_class_exact_two_witness_v1.txt");
    if (!out || !log || !cert || !witness) return 1222;
    out << "R-WALSH wave 12 fresh exact-two selected-plane skeleton census v1\n"
        << "GL42=" << global_maps.size() << " unordered_pair_universe=105 pair_orbits="
        << 1 << " representative=1,2 pair_orbit_size=" << pair_orbit.size() << "\n"
        << "pair_stabilizer=" << pair_stabilizer.size()
        << " selected_plane_orbit_size=" << selected_plane_orbit.size()
        << " fixed_first_stabilizer=" << fixed_first.size()
        << " first_relation_orbits=" << first_relations.size() << "\n"
        << "local_sharp_catalog=" << sharp_catalog.size()
        << " raw_second_candidates=" << raw_second_candidates
        << " compatible_pairs=" << compatible_pairs
        << " duplicate_logical_states=" << duplicate_skeletons
        << " distinct_pair_skeletons=" << pair_skeletons.size() << "\n"
        << "block_hist=" << integer_histogram(block_histogram) << "\n"
        << "chromatic_hist=" << integer_histogram(chromatic_histogram) << "\n"
        << "chromatic_block_hist=";
    for (const auto& item : chromatic_block_histogram) {
        out << item.first.first << ',' << item.first.second << ':' << item.second << ';';
    }
    out << "\nfinest_sharp_hist=" << integer_histogram(finest_sharp_histogram)
        << "\nfinest_exact_two_block_hist="
        << integer_histogram(finest_exact_two_block_histogram)
        << "\nminimum_chromatic=" << minimum_chromatic
        << " maximum_blocks=" << maximum_blocks << "\n"
        << "two_class_relations=16384 two_class_sharp_hist="
        << integer_histogram(two_class_sharp_histogram) << "\n"
        << "two_class_exact_two_witness_present=" << have_two_class_witness << "\n";
    if (have_two_class_witness) {
        out << "two_class_exact_two_witness=" << relation_string(two_class_witness) << "\n"
            << "two_class_witness_B_numerator=" << two_class_loss.ceiling
            << " denominator=4 true_loss_numerator=" << two_class_loss.global
            << " denominator=4\n";
    }
    out
        << "result=COMPLETE_PAIR_ORBIT_AND_LITERAL_EQUALITY_CONFLICT_SKELETON_CENSUS\n";
    log << "source=wave12_pair_skeleton_census_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=600\nclosed_stdin=1\narithmetic=integer\n"
        << "sampling=none\nskeleton_cap=" << pair_skeleton_cap
        << "\nskeleton_cap_hit=0\ndistinct_pair_skeletons=" << pair_skeletons.size()
        << "\nbinary_readback=complete\n";
    cert << "GL42_expected=20160\nGL42_observed=" << global_maps.size()
        << "\nall_unordered_pairs=105\npair_orbits=1\npair_orbit_size=" << pair_orbit.size()
        << "\npair_stabilizer_expected=192\npair_stabilizer_observed="
        << pair_stabilizer.size()
        << "\nselected_plane_stabilizer_transitive=1\nfixed_first_stabilizer="
        << fixed_first.size() << "\nlocal_catalog_expected=3920\nlocal_catalog_observed="
        << sharp_catalog.size() << "\nfirst_relation_reduction_exact=1\n"
        << "second_relation_unquotiented=1\noverlap_index_necessary_filter_only=1\n"
        << "global_union_conflict_check_every_candidate=1\n"
        << "fresh_selected_restriction_check_every_leaf=1\n"
        << "literal_logical_key_equality=1\ndistinct_pair_skeletons="
        << pair_skeletons.size() << "\nchromatic_search_exhaustive=1\n"
        << "fresh_all_fifteen_finest_restrictions=1\n"
        << "two_class_orientation_universe_expected=16384\n"
        << "two_class_orientation_universe_observed=16384\n"
        << "two_class_exact_two_witness_present=" << have_two_class_witness << "\n"
        << "binary_record_count=" << pair_skeletons.size()
        << "\nbinary_readback_to_eof=1\nskeleton_cap_hit=0\n"
        << "arithmetic=integer\nsampling=none\ncomplete=1\n";
    witness << "R-WALSH wave 12 canonical two-class exact-two search v1\n"
        << "canonical_relations=16384\nexact_two_witness_present="
        << have_two_class_witness << "\nsharp_hist="
        << integer_histogram(two_class_sharp_histogram) << "\n";
    if (have_two_class_witness) {
        witness << relation_string(two_class_witness) << "\nsharp_count=2\n"
            << "B_numerator=" << two_class_loss.ceiling << " denominator=4\n"
            << "true_loss_numerator=" << two_class_loss.global << " denominator=4\n"
            << "ceiling_hist=" << integer_histogram(two_class_loss.ceiling_histogram) << "\n"
            << "global_hist=" << integer_histogram(two_class_loss.global_histogram) << "\n";
    }
    std::cout << "complete skeletons=" << pair_skeletons.size()
              << " max_blocks=" << maximum_blocks << "\n";
    return 0;
}
