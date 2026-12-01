// Exact local audit of the ten split-class arrows on unordered pairs of five
// vertices. This program has no singleton classes or player strategy tables.
// Build with c++ -std=c++17 -O2 and run without defining NDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>

using Blocks = std::vector<int>;
using Degrees = std::array<int, 5>;
using Matching = std::array<int, 4>;
constexpr int edge_count = 10;
constexpr int scale = 1024;
constexpr int full_mask = (1 << edge_count) - 1;

// Bit order is 01,02,03,04,12,13,14,23,24,34.
const Blocks exceptional_start{7, 776, 112, 128};
std::array<std::array<int, 2>, edge_count> edges;
std::array<Degrees, 1 << edge_count> degree;
std::array<int, 1 << edge_count> degree_range;
std::array<int, 11> partition_count{}, maximum_endpoint{};
std::set<Blocks> bad_endpoints;
std::vector<Blocks> possible_ends;
std::array<int, 5> matchings_by_size{};
long long consistent_assignments = 0;
std::set<Blocks> exceptional_ends;

int range(const Degrees& values) {
    const auto bounds = std::minmax_element(values.begin(), values.end());
    return *bounds.second - *bounds.first;
}

// Each mask here is a union of whole color classes.
std::vector<int> color_subsets(const Blocks& blocks) {
    std::vector<int> subsets{0};
    subsets.reserve(1 << blocks.size());
    for (int block : blocks) {
        int previous = static_cast<int>(subsets.size());
        for (int i = 0; i < previous; ++i) subsets.push_back(subsets[i] | block);
    }
    return subsets;
}

void inspect_partition(const Blocks& blocks) {
    const auto subsets = color_subsets(blocks);
    int total = 0;
    for (int mask : subsets) total += degree_range[mask];
    // Positive-endpoint row sums are 2*degree-4.
    int scaled_width = 2 * total * (scale / static_cast<int>(subsets.size()));
    ++partition_count[blocks.size()];
    maximum_endpoint[blocks.size()] =
        std::max(maximum_endpoint[blocks.size()], scaled_width);
    if (2 * scaled_width > 9 * scale) {
        assert(4 * scaled_width == 19 * scale);
        auto sorted = blocks;
        std::sort(sorted.begin(), sorted.end());
        bad_endpoints.insert(sorted);
    }
    if (4 * scaled_width > 17 * scale) possible_ends.push_back(blocks);
}

void all_partitions(int next, Blocks& blocks) {
    if (next == edge_count) {
        inspect_partition(blocks);
        return;
    }
    int bit = 1 << next;
    for (std::size_t i = 0; i < blocks.size(); ++i) {
        blocks[i] += bit;
        all_partitions(next + 1, blocks);
        blocks[i] -= bit;
    }
    blocks.push_back(bit);
    all_partitions(next + 1, blocks);
    blocks.pop_back();
}

std::set<Blocks> start_orbit() {
    std::set<Blocks> result;
    Degrees perm{0, 1, 2, 3, 4};
    do {
        std::array<int, edge_count> image{};
        for (int i = 0; i < edge_count; ++i) {
            auto e = std::array<int, 2>{perm[edges[i][0]], perm[edges[i][1]]};
            std::sort(e.begin(), e.end());
            image[i] = static_cast<int>(std::find(edges.begin(), edges.end(), e)
                                        - edges.begin());
            assert(image[i] < edge_count);
        }
        Blocks transformed;
        for (int block : exceptional_start) {
            int mask = 0;
            for (int i = 0; i < edge_count; ++i)
                if (block & (1 << i)) mask |= 1 << image[i];
            transformed.push_back(mask);
        }
        std::sort(transformed.begin(), transformed.end());
        result.insert(transformed);
    } while (std::next_permutation(perm.begin(), perm.end()));
    return result;
}

struct EndpointPair {
    const Blocks& end;
    // For each pair of positive-sign color subsets, store the range of
    // degree(start positive) - degree(end positive), the actual arrow sum.
    std::vector<std::array<int, 16>> widths;
    Matching mate{};

    explicit EndpointPair(const Blocks& blocks) : end(blocks) {
        auto starts = color_subsets(exceptional_start);
        auto ends = color_subsets(end);
        widths.resize(ends.size());
        for (std::size_t b = 0; b < ends.size(); ++b)
            for (int a = 0; a < 16; ++a) {
                Degrees diff;
                for (int i = 0; i < 5; ++i)
                    diff[i] = degree[starts[a]][i] - degree[ends[b]][i];
                widths[b][a] = range(diff);
            }
    }

    void audit(int free_starts, int matched) {
        int sum = 0;
        int assignments = 0;
        for (int b = 0; b < static_cast<int>(widths.size()); ++b) {
            int forced_starts = 0;
            for (int i = 0; i < 4; ++i)
                if (mate[i] >= 0 && (b & (1 << mate[i]))) forced_starts |= 1 << i;
            int free_pattern = free_starts;
            for (;;) {
                sum += widths[b][forced_starts | free_pattern];
                ++assignments;
                if (!free_pattern) break;
                free_pattern = (free_pattern - 1) & free_starts;
            }
        }
        assert(assignments == (1 << (4 + end.size() - matched)));
        ++matchings_by_size[matched];
        consistent_assignments += assignments;
        if (2 * sum <= 9 * assignments) return;
        assert(8 * sum == 37 * assignments);
        assert((mate == Matching{2, 0, 1, -1}));
        assert(exceptional_ends.insert(end).second);
    }

    // The two endpoint partitions share physical labels by a partial
    // matching. Overlapping blocks cannot be matched: that would be a tie.
    void all_matchings(int i, int used_ends, int free_starts, int matched) {
        if (i == 4) {
            audit(free_starts, matched);
            return;
        }
        mate[i] = -1;
        all_matchings(i + 1, used_ends, free_starts | (1 << i), matched);
        for (int j = 0; j < static_cast<int>(end.size()); ++j) {
            if ((used_ends & (1 << j)) || (exceptional_start[i] & end[j])) continue;
            mate[i] = j;
            all_matchings(i + 1, used_ends | (1 << j), free_starts, matched + 1);
        }
    }
};

int main() {
#ifdef NDEBUG
    std::cerr << "Run with assertions enabled.\n";
    return 1;
#endif
    int position = 0;
    for (int i = 0; i < 5; ++i)
        for (int j = i + 1; j < 5; ++j) edges[position++] = {i, j};
    for (int mask = 0; mask <= full_mask; ++mask) {
        for (int i = 0; i < edge_count; ++i)
            if (mask & (1 << i))
                for (int vertex : edges[i]) ++degree[mask][vertex];
        degree_range[mask] = range(degree[mask]);
    }

    Blocks blocks;
    all_partitions(0, blocks);
    const std::array<int, 11> expected_counts{
        0,1,511,9330,34105,42525,22827,5880,750,45,1};
    const std::array<int, 11> expected_maxima{
        0,0,3072,4608,4864,4608,4480,4480,4240,4080,4000};
    assert(partition_count == expected_counts && maximum_endpoint == expected_maxima);
    assert(bad_endpoints.size() == 20 && bad_endpoints == start_orbit());
    assert(possible_ends.size() == 1829);
    for (const auto& end : possible_ends)
        EndpointPair(end).all_matchings(0, 0, 0, 0);

    assert((matchings_by_size == std::array<int, 5>{1829,22517,89259,128687,53059}));
    assert(consistent_assignments == 41720816);
    const std::set<Blocks> expected_ends{
        {177,14,832}, {49,142,832}, {49,14,960}, {49,14,832,128}};
    assert(exceptional_ends == expected_ends);
    std::cout << "115975 endpoint partitions; one exceptional start orbit (20 members).\n"
              << "1829 candidate ends; 295351 partial matchings; 41720816 sign assignments.\n"
              << "Exactly four canonical configurations above 9/2, each at 37/8.\n";
}
