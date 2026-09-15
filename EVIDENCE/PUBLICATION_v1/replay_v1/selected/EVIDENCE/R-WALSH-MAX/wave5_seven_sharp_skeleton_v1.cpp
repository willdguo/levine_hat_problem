#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <unistd.h>
#include <vector>

using LocalPartition = std::array<unsigned char, 14>;
using Arc = std::array<unsigned char, 2>;
using Arcs = std::array<Arc, 7>;

struct State {
    std::array<unsigned char, 30> parent{};
    std::array<std::uint32_t, 30> forbidden{};
};

struct MappedRelation {
    std::array<unsigned char, 14> tokens{};
    LocalPartition blocks{};
    std::array<unsigned char, 30> block_of_token{};
};

struct OrbitResult {
    std::array<std::uint64_t, 8> nodes{};
    std::uint64_t leaves = 0;
    std::map<int, std::uint64_t> block_histogram;
    std::map<std::pair<int, int>, std::uint64_t> block_merge_histogram;
};

static std::vector<LocalPartition> sharp_catalog;
static std::set<LocalPartition> sharp_catalog_set;
static std::array<int, 7> selected_normals{};
static std::array<int, 7> selected_plane_masks{};
static std::array<std::vector<MappedRelation>, 7> mapped_catalogs;
static std::array<std::unordered_map<std::string, std::vector<int>>, 7> candidate_indexes;
static OrbitResult current_result;

static int parity(int x) {
    return __builtin_popcount(static_cast<unsigned>(x)) & 1;
}

static int gf2_rank(const std::vector<int>& values) {
    std::array<int, 4> basis{};
    int rank = 0;
    for (int value : values) {
        int x = value;
        while (x) {
            const int pivot = 31 - __builtin_clz(static_cast<unsigned>(x));
            if (basis[pivot]) x ^= basis[pivot];
            else {
                basis[pivot] = x;
                ++rank;
                break;
            }
        }
    }
    return rank;
}

static std::vector<std::array<int, 8>> gl3_maps() {
    std::vector<std::array<int, 8>> maps;
    for (int a = 1; a < 8; ++a) {
        for (int b = 1; b < 8; ++b) {
            if (b == a) continue;
            for (int c = 1; c < 8; ++c) {
                if (c == a || c == b || c == (a ^ b)) continue;
                std::array<int, 8> map{};
                for (int x = 0; x < 8; ++x) {
                    map[x] = ((x & 1) ? a : 0) ^ ((x & 2) ? b : 0) ^ ((x & 4) ? c : 0);
                }
                maps.push_back(map);
            }
        }
    }
    return maps;
}

static LocalPartition canonical_partition(const Arcs& arcs) {
    LocalPartition result{};
    std::array<unsigned char, 16> rename{};
    rename.fill(255);
    unsigned char next = 0;
    for (int a = 0; a < 7; ++a) {
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            const unsigned char vertex = arcs[a][endpoint];
            if (rename[vertex] == 255) rename[vertex] = next++;
            result[2 * a + endpoint] = rename[vertex];
        }
    }
    return result;
}

static Arcs orient(Arcs arcs, int mask) {
    for (int a = 0; a < 7; ++a) if ((mask >> a) & 1) {
        std::swap(arcs[a][0], arcs[a][1]);
    }
    return arcs;
}

static Arcs transform_labels(const Arcs& arcs, const std::array<int, 8>& map) {
    Arcs transformed{};
    for (int a = 1; a < 8; ++a) transformed[map[a] - 1] = arcs[a - 1];
    return transformed;
}

static void build_sharp_catalog() {
    const auto maps = gl3_maps();
    if (maps.size() != 168) {
        std::cerr << "GL(3,2) count failure\n";
        std::exit(2);
    }
    const std::array<Arcs, 5> templates = {
        Arcs{Arc{0,1},Arc{0,1},Arc{2,3},Arc{0,2},Arc{1,2},Arc{1,3},Arc{0,3}},
        Arcs{Arc{0,1},Arc{0,1},Arc{0,2},Arc{0,3},Arc{1,3},Arc{1,3},Arc{0,3}},
        Arcs{Arc{0,1},Arc{0,1},Arc{2,3},Arc{0,4},Arc{1,4},Arc{1,4},Arc{0,4}},
        Arcs{Arc{0,1},Arc{0,2},Arc{0,3},Arc{0,4},Arc{1,4},Arc{2,4},Arc{3,4}},
        Arcs{Arc{0,1},Arc{0,2},Arc{0,3},Arc{0,4},Arc{1,4},Arc{2,4},Arc{4,5}}
    };
    const std::array<std::size_t, 5> expected_sizes = {1344, 672, 112, 448, 1344};
    std::array<std::set<LocalPartition>, 5> orbit_sets;
    for (int type = 0; type < 5; ++type) {
        for (int orientation = 0; orientation < 128; ++orientation) {
            bool allowed = false;
            if (type < 3) {
                allowed = !parity(orientation & 75) && !parity(orientation & 51);
            } else if (type == 3) {
                allowed = !parity(orientation & 75) && !parity(orientation & 45) &&
                          !parity(orientation & 30);
            } else {
                allowed = parity(orientation & 75) && !parity(orientation & 45) &&
                          !parity(orientation & 30);
            }
            if (!allowed) continue;
            const Arcs oriented = orient(templates[type], orientation);
            for (const auto& map : maps) {
                orbit_sets[type].insert(canonical_partition(transform_labels(oriented, map)));
            }
        }
        if (orbit_sets[type].size() != expected_sizes[type]) {
            std::cerr << "local orbit-size failure type=" << type
                      << " observed=" << orbit_sets[type].size() << "\n";
            std::exit(3);
        }
        for (const auto& relation : orbit_sets[type]) {
            if (!sharp_catalog_set.insert(relation).second) {
                std::cerr << "local orbit intersection failure\n";
                std::exit(4);
            }
        }
    }
    if (sharp_catalog_set.size() != 3920) {
        std::cerr << "sharp catalog count failure\n";
        std::exit(5);
    }
    sharp_catalog.assign(sharp_catalog_set.begin(), sharp_catalog_set.end());
}

static int root(const State& state, int token) {
    while (state.parent[token] != token) token = state.parent[token];
    return token;
}

static void join(State& state, int a, int b) {
    a = root(state, a);
    b = root(state, b);
    if (a != b) state.parent[b] = static_cast<unsigned char>(a);
}

static bool inequalities_hold(const State& state) {
    for (int i = 0; i < 30; ++i) {
        for (int j = i + 1; j < 30; ++j) {
            if (((state.forbidden[i] >> j) & 1u) && root(state, i) == root(state, j)) return false;
        }
    }
    return true;
}

static State initial_state() {
    State state;
    for (int i = 0; i < 30; ++i) state.parent[i] = static_cast<unsigned char>(i);
    for (int a = 1; a < 16; ++a) {
        const int x = 2 * (a - 1);
        const int y = x + 1;
        state.forbidden[x] |= 1u << y;
        state.forbidden[y] |= 1u << x;
    }
    return state;
}

static bool add_relation(const State& old_state, const MappedRelation& relation, State& next) {
    next = old_state;
    std::array<int, 16> representative{};
    representative.fill(-1);
    for (int i = 0; i < 14; ++i) {
        const int block = relation.blocks[i];
        const int token = relation.tokens[i];
        if (representative[block] < 0) representative[block] = token;
        else join(next, representative[block], token);
    }
    if (!inequalities_hold(next)) return false;
    for (int i = 0; i < 14; ++i) {
        for (int j = i + 1; j < 14; ++j) {
            if (relation.blocks[i] == relation.blocks[j]) continue;
            const int x = relation.tokens[i];
            const int y = relation.tokens[j];
            if (root(next, x) == root(next, y)) return false;
            next.forbidden[x] |= 1u << y;
            next.forbidden[y] |= 1u << x;
        }
    }
    return true;
}

static std::array<int, 8> plane_coordinate_map(int normal) {
    std::vector<int> labels;
    for (int a = 1; a < 16; ++a) if (parity(a & normal) == 0) labels.push_back(a);
    if (labels.size() != 7) std::exit(6);
    int b1 = 0, b2 = 0, b4 = 0;
    for (int a : labels) {
        if (!b1) {
            b1 = a;
            continue;
        }
        if (!b2 && a != b1) {
            b2 = a;
            continue;
        }
        if (!b4 && gf2_rank({b1, b2, a}) == 3) {
            b4 = a;
            break;
        }
    }
    if (!b1 || !b2 || !b4) std::exit(7);
    std::array<int, 8> map{};
    for (int x = 0; x < 8; ++x) {
        map[x] = ((x & 1) ? b1 : 0) ^ ((x & 2) ? b2 : 0) ^ ((x & 4) ? b4 : 0);
    }
    return map;
}

static MappedRelation map_relation_to_plane(const LocalPartition& local, int normal) {
    const auto coordinate_map = plane_coordinate_map(normal);
    MappedRelation mapped;
    mapped.block_of_token.fill(255);
    for (int local_label = 1; local_label < 8; ++local_label) {
        const int global_label = coordinate_map[local_label];
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            const int local_token = 2 * (local_label - 1) + endpoint;
            const int global_token = 2 * (global_label - 1) + endpoint;
            mapped.tokens[local_token] = static_cast<unsigned char>(global_token);
            mapped.blocks[local_token] = local[local_token];
            mapped.block_of_token[global_token] = local[local_token];
        }
    }
    return mapped;
}

static std::array<int, 6> intersection_tokens(int first_normal, int second_normal) {
    std::array<int, 6> tokens{};
    int position = 0;
    for (int a = 1; a < 16; ++a) {
        if (parity(a & first_normal) == 0 && parity(a & second_normal) == 0) {
            tokens[position++] = 2 * (a - 1);
            tokens[position++] = 2 * (a - 1) + 1;
        }
    }
    if (position != 6) std::exit(8);
    return tokens;
}

template <typename ClassFunction>
static void append_signature(std::string& key, const std::array<int, 6>& tokens,
                             ClassFunction class_of) {
    std::array<int, 30> rename{};
    rename.fill(-1);
    int next = 0;
    for (int token : tokens) {
        const int original = class_of(token);
        if (rename[original] < 0) rename[original] = next++;
        key.push_back(static_cast<char>(rename[original]));
    }
    key.push_back(static_cast<char>(31));
}

static std::string relation_index_key(const MappedRelation& relation, int depth) {
    std::string key;
    for (int previous = 0; previous < depth; ++previous) {
        const auto tokens = intersection_tokens(selected_normals[depth], selected_normals[previous]);
        append_signature(key, tokens, [&](int token) {
            const int block = relation.block_of_token[token];
            if (block == 255) std::exit(9);
            return block;
        });
    }
    return key;
}

static std::string state_index_key(const State& state, int depth) {
    std::string key;
    for (int previous = 0; previous < depth; ++previous) {
        const auto tokens = intersection_tokens(selected_normals[depth], selected_normals[previous]);
        append_signature(key, tokens, [&](int token) { return root(state, token); });
    }
    return key;
}

static LocalPartition induced_local_partition(const State& state, int normal) {
    const auto coordinate_map = plane_coordinate_map(normal);
    LocalPartition relation{};
    std::array<int, 30> rename{};
    rename.fill(-1);
    int next = 0;
    for (int local_label = 1; local_label < 8; ++local_label) {
        const int global_label = coordinate_map[local_label];
        for (int endpoint = 0; endpoint < 2; ++endpoint) {
            const int local_token = 2 * (local_label - 1) + endpoint;
            const int global_token = 2 * (global_label - 1) + endpoint;
            const int r = root(state, global_token);
            if (rename[r] < 0) rename[r] = next++;
            relation[local_token] = static_cast<unsigned char>(rename[r]);
        }
    }
    return relation;
}

static void inspect_leaf(const State& state) {
    ++current_result.leaves;
    for (int depth = 0; depth < 7; ++depth) {
        const auto induced = induced_local_partition(state, selected_normals[depth]);
        if (!sharp_catalog_set.count(induced)) {
            std::cerr << "final induced-restriction failure\n";
            std::exit(10);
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
            if (x == y) std::exit(11);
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

static void search(int depth, const State& state) {
    ++current_result.nodes[depth];
    if (depth == 7) {
        inspect_leaf(state);
        return;
    }
    const std::string key = state_index_key(state, depth);
    const auto found = candidate_indexes[depth].find(key);
    if (found == candidate_indexes[depth].end()) return;
    for (int candidate_index : found->second) {
        State next;
        if (add_relation(state, mapped_catalogs[depth][candidate_index], next)) {
            search(depth + 1, next);
        }
    }
}

static OrbitResult run_orbit(const std::array<int, 7>& normals) {
    selected_normals = normals;
    for (int depth = 0; depth < 7; ++depth) {
        int plane_mask = 0;
        for (int a = 1; a < 16; ++a) if (parity(a & selected_normals[depth]) == 0) {
            plane_mask |= 1 << (a - 1);
        }
        if (__builtin_popcount(static_cast<unsigned>(plane_mask)) != 7) std::exit(12);
        selected_plane_masks[depth] = plane_mask;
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
    current_result = OrbitResult{};
    search(0, initial_state());
    return current_result;
}

static std::string integer_histogram(const std::map<int, std::uint64_t>& histogram) {
    std::ostringstream out;
    bool first = true;
    for (const auto& [key, count] : histogram) {
        if (!first) out << ',';
        first = false;
        out << key << ':' << count;
    }
    return out.str();
}

static std::string pair_histogram(
    const std::map<std::pair<int, int>, std::uint64_t>& histogram) {
    std::ostringstream out;
    bool first = true;
    for (const auto& [key, count] : histogram) {
        if (!first) out << ',';
        first = false;
        out << key.first << '/' << key.second << ':' << count;
    }
    return out.str();
}

int main() {
    alarm(900);
    build_sharp_catalog();
    const std::array<std::array<int, 7>, 6> representatives = {
        std::array<int,7>{1,2,3,4,5,6,7},
        std::array<int,7>{1,2,3,4,5,6,8},
        std::array<int,7>{1,2,3,4,5,8,9},
        std::array<int,7>{1,2,3,4,6,8,9},
        std::array<int,7>{2,3,4,5,6,8,9},
        std::array<int,7>{4,5,6,7,8,9,10}
    };

    std::array<OrbitResult, 6> results{};
    for (int orbit = 0; orbit < 6; ++orbit) {
        results[orbit] = run_orbit(representatives[orbit]);
        std::cout << "orbit=" << orbit + 1 << " leaves=" << results[orbit].leaves << "\n";
    }

    const std::string base = "EVIDENCE/R-WALSH-MAX/";
    std::ofstream out(base + "wave5_seven_sharp_skeleton_v1.out");
    std::ofstream log(base + "wave5_seven_sharp_skeleton_v1.log");
    std::ofstream cert(base + "wave5_seven_sharp_skeleton_v1.cert");
    if (!out || !log || !cert) return 13;
    out << "R-WALSH wave 5 exact seven-sharp gluing skeletons v1\n"
        << "local_sharp_catalog=" << sharp_catalog.size() << " plane_set_orbits=6\n";
    std::uint64_t total_leaves = 0;
    for (int orbit = 0; orbit < 6; ++orbit) {
        total_leaves += results[orbit].leaves;
        out << "orbit=" << orbit + 1 << " normals=";
        for (int i = 0; i < 7; ++i) {
            if (i) out << ',';
            out << representatives[orbit][i];
        }
        out << " nodes=";
        for (int depth = 0; depth <= 7; ++depth) {
            if (depth) out << ',';
            out << depth << ':' << results[orbit].nodes[depth];
        }
        out << " leaves=" << results[orbit].leaves
            << " block_hist=" << integer_histogram(results[orbit].block_histogram)
            << " block_mergeable_hist=" << pair_histogram(results[orbit].block_merge_histogram)
            << "\n";
    }
    out << "total_skeletons=" << total_leaves << " result=COMPLETE_MINIMAL_GLUING_CENSUS\n";
    log << "source=wave5_seven_sharp_skeleton_v1.cpp\nstatus=complete\n"
        << "timeout_seconds=900\narithmetic=integer\nsampling=none\n"
        << "local_sharp_catalog=" << sharp_catalog.size() << "\n"
        << "plane_set_orbits=6\ntotal_skeletons=" << total_leaves << "\n";
    cert << "local_orbit_sizes=1344,672,112,448,1344\n"
        << "local_catalog_expected=3920\nlocal_catalog_observed=" << sharp_catalog.size() << "\n"
        << "selected_plane_set_orbits=6\n"
        << "state_encoding=one union-find on 30 endpoint tokens plus permanent inequalities\n"
        << "transitive_closure_checked_at_each_extension=1\n"
        << "fresh_final_induced_restriction_check=1\n"
        << "total_skeletons=" << total_leaves << "\ncomplete=1\n";
    std::cout << "complete total_skeletons=" << total_leaves << "\n";
    return 0;
}

