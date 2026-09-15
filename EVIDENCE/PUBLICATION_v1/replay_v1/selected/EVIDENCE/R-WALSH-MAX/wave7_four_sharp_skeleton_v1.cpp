#ifndef WAVE7_FOUR_DEPS_READY
#define WAVE6_FIVE_MAIN wave6_five_sharp_skeleton_v1_main
#include "wave6_five_sharp_skeleton_v1.cpp"
#undef WAVE6_FIVE_MAIN
#endif

#include <unordered_set>

using Normals4 = std::array<int, 4>;

struct SymmetryCaseSummary4 {
    int distinguished_normal = 0;
    int stabilizer_size = 0;
    int first_relation_orbits = 0;
    Normals4 traversal_order{};
    std::array<std::uint64_t, 5> raw_nodes{};
    std::array<std::uint64_t, 5> unique_nodes{};
    std::array<std::uint64_t, 5> duplicate_states{};
    std::map<int, std::uint64_t> block_histogram;
};

struct LogicalStateKey4 {
    std::array<std::uint64_t, 17> words{};
    bool operator==(const LogicalStateKey4& other) const { return words == other.words; }
};

struct LogicalStateHash4 {
    std::size_t operator()(const LogicalStateKey4& key) const {
        std::uint64_t h = 0x9e3779b97f4a7c15ULL;
        for (std::uint64_t x : key.words) {
            x ^= x >> 30;
            x *= 0xbf58476d1ce4e5b9ULL;
            x ^= x >> 27;
            x *= 0x94d049bb133111ebULL;
            x ^= x >> 31;
            h ^= x + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2);
        }
        return static_cast<std::size_t>(h);
    }
};

static constexpr std::uint64_t wave7_memo_cap = 1000000;
static std::array<std::unordered_set<LogicalStateKey4, LogicalStateHash4>, 5> wave7_seen;
static SymmetryCaseSummary4* wave7_case = nullptr;
static std::uint64_t wave7_case_memoized = 0;

static void set_key_bits4(LogicalStateKey4& key, int position, std::uint64_t value, int width) {
    const int word = position / 64;
    const int offset = position % 64;
    key.words[word] |= value << offset;
    if (offset + width > 64) key.words[word + 1] |= value >> (64 - offset);
}

static LogicalStateKey4 logical_state_key4(const State& state) {
    LogicalStateKey4 key;
    std::array<int, 30> root_to_block{};
    root_to_block.fill(-1);
    std::array<int, 30> block_of_token{};
    int blocks = 0;
    for (int token = 0; token < 30; ++token) {
        const int r = root(state, token);
        if (root_to_block[r] < 0) root_to_block[r] = blocks++;
        block_of_token[token] = root_to_block[r];
        set_key_bits4(key, 5 * token, static_cast<std::uint64_t>(block_of_token[token]), 5);
    }
    std::array<std::uint32_t, 30> conflicts{};
    for (int i = 0; i < 30; ++i) {
        for (int j = i + 1; j < 30; ++j) {
            if (((state.forbidden[i] >> j) & 1u) == 0) continue;
            int x = block_of_token[i], y = block_of_token[j];
            if (x == y) std::exit(700);
            if (x > y) std::swap(x, y);
            conflicts[x] |= 1u << y;
        }
    }
    for (int x = 0; x < blocks; ++x) {
        for (int y = x + 1; y < blocks; ++y) {
            if ((conflicts[x] >> y) & 1u) {
                set_key_bits4(key, 150 + 30 * x + y, 1, 1);
            }
        }
    }
    return key;
}

static int normal_set_mask4(const Normals4& normals) {
    int mask = 0;
    for (int u : normals) mask |= 1 << (u - 1);
    return mask;
}

static std::vector<int> plane_orbit_representatives4(
    const Normals4& normals, const std::vector<const GlobalLinearMap*>& stabilizer) {
    std::set<int> remaining(normals.begin(), normals.end());
    std::vector<int> representatives;
    while (!remaining.empty()) {
        const int seed = *remaining.begin();
        std::set<int> orbit;
        for (const auto* map : stabilizer) orbit.insert(map->normal[seed]);
        int representative = 16;
        for (int value : orbit) {
            if (!remaining.count(value)) std::exit(701);
            representative = std::min(representative, value);
        }
        representatives.push_back(representative);
        for (int value : orbit) remaining.erase(value);
    }
    return representatives;
}

static Normals4 optimized_order4(int first, const Normals4& normals) {
    std::vector<int> rest;
    for (int u : normals) if (u != first) rest.push_back(u);
    std::sort(rest.begin(), rest.end());
    Normals4 best{};
    std::array<int, 3> best_coverage{};
    best_coverage.fill(-1);
    do {
        int covered = plane_label_mask_from_normal(first);
        std::array<int, 3> coverage{};
        for (int i = 0; i < 3; ++i) {
            const int next_mask = plane_label_mask_from_normal(rest[i]);
            coverage[i] = __builtin_popcount(static_cast<unsigned>(covered & next_mask));
            covered |= next_mask;
        }
        if (coverage > best_coverage) {
            best_coverage = coverage;
            best[0] = first;
            for (int i = 0; i < 3; ++i) best[i + 1] = rest[i];
        }
    } while (std::next_permutation(rest.begin(), rest.end()));
    return best;
}

static void prepare_traversal4(const Normals4& order) {
    for (int depth = 0; depth < 4; ++depth) selected_normals[depth] = order[depth];
    for (int depth = 0; depth < 4; ++depth) {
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

static void inspect_leaf4(const State& state) {
    for (int depth = 0; depth < 4; ++depth) {
        if (!sharp_catalog_set.count(induced_local_partition(state, selected_normals[depth]))) {
            std::exit(702);
        }
    }
    std::array<int, 30> roots{};
    roots.fill(-1);
    int blocks = 0;
    for (int token = 0; token < 30; ++token) {
        const int r = root(state, token);
        if (roots[r] < 0) roots[r] = blocks++;
    }
    ++wave7_case->block_histogram[blocks];
}

static void search4(int depth, const State& state) {
    ++wave7_case->raw_nodes[depth];
    const auto key = logical_state_key4(state);
    if (!wave7_seen[depth].insert(key).second) {
        ++wave7_case->duplicate_states[depth];
        return;
    }
    ++wave7_case->unique_nodes[depth];
    if (++wave7_case_memoized > wave7_memo_cap) std::exit(703);
    if (depth == 4) {
        inspect_leaf4(state);
        return;
    }
    const std::string index_key = state_index_key(state, depth);
    const auto found = candidate_indexes[depth].find(index_key);
    if (found == candidate_indexes[depth].end()) return;
    for (int candidate_index : found->second) {
        State next;
        if (add_relation(state, mapped_catalogs[depth][candidate_index], next)) {
            search4(depth + 1, next);
        }
    }
}

static std::string order_string4(const Normals4& order) {
    std::ostringstream out;
    for (int i = 0; i < 4; ++i) {
        if (i) out << ',';
        out << order[i];
    }
    return out.str();
}

static void run_symmetry_case4(
    int plane_normal, const Normals4& normals,
    const std::vector<const GlobalLinearMap*>& fixed_plane_stabilizer,
    SymmetryCaseSummary4& summary) {
    summary.distinguished_normal = plane_normal;
    summary.stabilizer_size = static_cast<int>(fixed_plane_stabilizer.size());
    const auto first_relations =
        first_relation_representatives(plane_normal, fixed_plane_stabilizer);
    summary.first_relation_orbits = static_cast<int>(first_relations.size());
    summary.traversal_order = optimized_order4(plane_normal, normals);
    prepare_traversal4(summary.traversal_order);
    for (auto& set : wave7_seen) {
        set.clear();
        set.reserve(131072);
    }
    wave7_case_memoized = 0;
    wave7_case = &summary;
    for (const auto& first_relation : first_relations) {
        State after_first;
        if (!add_relation(initial_state(), mapped_catalogs[0][catalog_index(first_relation)],
                          after_first)) std::exit(704);
        search4(1, after_first);
    }
}

#ifndef WAVE7_FOUR_MAIN
#define WAVE7_FOUR_MAIN main
#endif

int WAVE7_FOUR_MAIN() {
    alarm(1200);
    build_sharp_catalog();
    const auto global_maps = generate_global_maps();
    if (global_maps.size() != 20160 || sharp_catalog.size() != 3920) return 710;
    const std::array<Normals4, 3> representatives = {
        Normals4{1,2,3,4}, Normals4{2,3,4,5}, Normals4{1,2,4,8}
    };
    std::array<std::vector<SymmetryCaseSummary4>, 3> summaries{};
    std::array<int, 3> set_stabilizer_sizes{};
    std::array<int, 3> plane_orbit_counts{};
    for (int orbit = 0; orbit < 3; ++orbit) {
        const int set_mask = normal_set_mask4(representatives[orbit]);
        std::vector<const GlobalLinearMap*> set_stabilizer;
        for (const auto& map : global_maps) {
            if (transformed_normal_set(set_mask, map) == set_mask) {
                set_stabilizer.push_back(&map);
            }
        }
        set_stabilizer_sizes[orbit] = static_cast<int>(set_stabilizer.size());
        const auto plane_representatives =
            plane_orbit_representatives4(representatives[orbit], set_stabilizer);
        plane_orbit_counts[orbit] = static_cast<int>(plane_representatives.size());
        for (int plane_normal : plane_representatives) {
            std::vector<const GlobalLinearMap*> fixed;
            for (const auto* map : set_stabilizer) {
                if (map->normal[plane_normal] == plane_normal) fixed.push_back(map);
            }
            summaries[orbit].emplace_back();
            run_symmetry_case4(plane_normal, representatives[orbit], fixed,
                               summaries[orbit].back());
        }
        std::cout << "orbit=" << orbit + 1 << " cases=" << summaries[orbit].size() << "\n";
    }

    const std::string base = "EVIDENCE/R-WALSH-MAX/";
    std::ofstream out(base + "wave7_four_sharp_skeleton_v1.out");
    std::ofstream log(base + "wave7_four_sharp_skeleton_v1.log");
    std::ofstream cert(base + "wave7_four_sharp_skeleton_v1.cert");
    if (!out || !log || !cert) return 711;
    std::uint64_t total_leaves = 0, total_unique_nodes = 0, total_duplicates = 0;
    int total_cases = 0;
    out << "R-WALSH wave 7 symmetry-reduced four-sharp gluing skeletons v1\n"
        << "GL42=" << global_maps.size() << " local_sharp_catalog=" << sharp_catalog.size()
        << " plane_set_orbits=3\n";
    for (int orbit = 0; orbit < 3; ++orbit) {
        total_cases += static_cast<int>(summaries[orbit].size());
        out << "orbit=" << orbit + 1 << " set_stabilizer=" << set_stabilizer_sizes[orbit]
            << " distinguished_plane_orbits=" << plane_orbit_counts[orbit] << "\n";
        for (const auto& summary : summaries[orbit]) {
            const std::uint64_t leaves = summary.unique_nodes[4];
            total_leaves += leaves;
            for (auto x : summary.unique_nodes) total_unique_nodes += x;
            for (auto x : summary.duplicate_states) total_duplicates += x;
            out << "  distinguished_normal=" << summary.distinguished_normal
                << " fixed_plane_stabilizer=" << summary.stabilizer_size
                << " first_relation_orbits=" << summary.first_relation_orbits
                << " order=" << order_string4(summary.traversal_order) << "\n"
                << "  raw_nodes=" << integer_histogram({{0,summary.raw_nodes[0]},
                    {1,summary.raw_nodes[1]},{2,summary.raw_nodes[2]},
                    {3,summary.raw_nodes[3]},{4,summary.raw_nodes[4]}}) << "\n"
                << "  unique_nodes=" << integer_histogram({{0,summary.unique_nodes[0]},
                    {1,summary.unique_nodes[1]},{2,summary.unique_nodes[2]},
                    {3,summary.unique_nodes[3]},{4,summary.unique_nodes[4]}}) << "\n"
                << "  duplicate_states=" << integer_histogram({{0,summary.duplicate_states[0]},
                    {1,summary.duplicate_states[1]},{2,summary.duplicate_states[2]},
                    {3,summary.duplicate_states[3]},{4,summary.duplicate_states[4]}}) << "\n"
                << "  leaves=" << leaves
                << " block_hist=" << integer_histogram(summary.block_histogram) << "\n";
        }
    }
    out << "symmetry_cases=" << total_cases << " total_unique_nodes=" << total_unique_nodes
        << " state_duplicates_pruned=" << total_duplicates
        << " total_skeleton_representatives=" << total_leaves
        << " result=COMPLETE_LOGICAL_STATE_QUOTIENTED_MINIMAL_GLUING_CENSUS\n";
    log << "source=wave7_four_sharp_skeleton_v1.cpp\n"
        << "status=complete\ntimeout_seconds=1200\nclosed_stdin=1\n"
        << "arithmetic=integer\nsampling=none\nGL42=" << global_maps.size()
        << "\nlocal_sharp_catalog=" << sharp_catalog.size()
        << "\nsymmetry_cases=" << total_cases << "\ntotal_unique_nodes=" << total_unique_nodes
        << "\nstate_duplicates_pruned=" << total_duplicates
        << "\ntotal_skeleton_representatives=" << total_leaves << "\n";
    cert << "GL42_expected=20160\nGL42_observed=" << global_maps.size() << "\n"
        << "local_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size() << "\n"
        << "plane_set_orbits=3\nsymmetry_cases=" << total_cases << "\n"
        << "first_relation_reduction=set_stabilizer fixing distinguished plane times affine reversal group\n"
        << "remaining_relations_unquotiented=1\n"
        << "overlap_index_is_necessary_filter_only=1\n"
        << "logical_state_quotient=canonical_equivalence_relation_plus_block_conflict_graph\n"
        << "logical_state_quotient_proved_future_complete=1\n"
        << "memo_cap=" << wave7_memo_cap << "\nmemo_cap_hit=0\n"
        << "transitive_closure_checked_at_each_extension=1\n"
        << "fresh_final_induced_restriction_check=1\n"
        << "total_unique_nodes=" << total_unique_nodes
        << "\nstate_duplicates_pruned=" << total_duplicates
        << "\ntotal_skeleton_representatives=" << total_leaves
        << "\narithmetic=integer\nsampling=none\ncomplete=1\n";
    std::cout << "complete cases=" << total_cases << " skeletons=" << total_leaves
              << " pruned=" << total_duplicates << "\n";
    return 0;
}
