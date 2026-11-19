// Upper bound for four-color rainbow lines on the 31 nonzero binary
// five-vectors. Compile using c++ -O3 -std=c++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

namespace {
constexpr int vectors = 16;
constexpr int subsets = 1 << vectors;
constexpr int cutoff = 163;
using Chart = std::array<int, vectors>;
using Colors = std::array<int, 4>;
Chart color{}, line_count{};
Colors color_count{};
int previous_pair[vectors][7][2]{};
std::vector<Chart> linear_group;
std::unordered_set<std::uint32_t> seen;
std::vector<std::pair<int, Chart>> representatives;
std::uint64_t visits = 0;
bool check_pasch = false;

// Extend the images of the first k basis vectors by an independent vector.
void build_group(Chart map, int span_size) {
    if (span_size == vectors) {
        linear_group.push_back(map);
        return;
    }
    for (int next = 1; next < vectors; ++next) {
        if (std::find(map.begin(), map.begin()+span_size, next) != map.begin()+span_size) continue;
        for (int v = 0; v < span_size; ++v) map[v+span_size] = map[v] ^ next;
        build_group(map, 2*span_size);
    }
}

std::uint32_t encode(const Chart &map) {
    Colors name = {-1, -1, -1, -1};
    int used = 0;
    std::uint32_t code = 0;
    for (int v = 1; v < vectors; ++v) {
        const int c = color[map[v]];
        if (name[c] < 0) name[c] = used++;
        code |= std::uint32_t(name[c]) << (2*v-2);
    }
    return code;
}

void record(int score) {
    if (score < (check_pasch ? 17 : cutoff) || seen.count(encode(linear_group.front()))) return;
    representatives.emplace_back(score, color);
    for (const Chart &g : linear_group) seen.insert(encode(g));
}

void color_hyperplane(int v, int used, int nonrainbow, int collisions) {
    if (v == vectors) {
        ++visits;
        record(check_pasch ? 35-nonrainbow : 7*(35-nonrainbow) + collisions);
        return;
    }
    Colors extra{};
    for (int j = 0; j < line_count[v]; ++j) {
        const int a = color[previous_pair[v][j][0]];
        const int b = color[previous_pair[v][j][1]];
        if (a == b) {
            for (int &n : extra) ++n;
        } else {
            ++extra[a];
            ++extra[b];
        }
    }
    for (int c = 0; c < std::min(4, used+1); ++c) {
        color[v] = c;
        const int previous = color_count[c]++;
        color_hyperplane(v+1, std::max(used, c+1), nonrainbow+extra[c], collisions+previous);
        --color_count[c];
    }
}

// For outside color class S, its score contribution is
// -6*(choose(|S|,2) + |S|*d) + 14*e(S), with d the number of inside
// points of its color, and e(S) the number of pairs with inside difference
// of that color. The constant term shared by the four classes is 7*120.
int outside_maximum(const Chart &inside) {
    Colors degree{};
    int neighbors[4][vectors]{};
    for (int h = 1; h < vectors; ++h) {
        const int c = inside[h];
        ++degree[c];
        for (int v = 0; v < vectors; ++v) neighbors[c][v] |= 1 << (v ^ h);
    }
    static int contribution[4][subsets]{};
    static int pair_best[2][subsets];
    for (int c = 0; c < 4; ++c) {
        for (int mask = 1; mask < subsets; ++mask) {
            const int v = __builtin_ctz(mask);
            const int rest = mask & (mask-1);
            contribution[c][mask] = contribution[c][rest] - 6*(__builtin_popcount(rest)+degree[c])
                                  + 14*__builtin_popcount(rest & neighbors[c][v]);
        }
    }
    for (int pair = 0; pair < 2; ++pair) {
        for (int mask = 0; mask < subsets; ++mask) {
            int best = -5000;
            for (int part = mask; ; part = (part-1) & mask) {
                best = std::max(best, contribution[2*pair][part]+contribution[2*pair+1][mask^part]);
                if (part == 0) break;
            }
            pair_best[pair][mask] = best;
        }
    }
    int best = -5000;
    for (int mask = 0; mask < subsets; ++mask) {
        best = std::max(best, pair_best[0][mask]+pair_best[1][(subsets-1)^mask]);
    }
    return 7*120 + best;
}

using LineSet = std::uint64_t;
struct Plane {
    LineSet all = 0;
    std::array<LineSet, 7> quartets{};
};
std::vector<std::array<int, 3>> lines;
std::vector<Plane> planes;
std::array<int, 36> minimum_gap;

void build_planes() {
    for (int a = 1; a < vectors; ++a) {
        for (int b = a+1; b < vectors; ++b) {
            if ((a^b) > b) lines.push_back({a, b, a^b});
        }
    }
    for (int normal = 1; normal < vectors; ++normal) {
        Plane plane;
        std::array<LineSet, vectors> through{};
        for (unsigned j = 0; j < lines.size(); ++j) {
            const auto &l = lines[j];
            if (__builtin_parity(normal & l[0]) || __builtin_parity(normal & l[1])) continue;
            plane.all |= LineSet(1) << j;
            for (int h : l) through[h] |= LineSet(1) << j;
        }
        int count = 0;
        for (LineSet star : through) {
            if (star) plane.quartets[count++] = plane.all ^ star;
        }
        assert(count == 7 && __builtin_popcountll(plane.all) == 7);
        planes.push_back(plane);
    }
    assert(lines.size() == 35 && planes.size() == 15);
}

void test_subsets(LineSet marks, unsigned next) {
    const int r = __builtin_popcountll(marks);
    if (r < 17) return;
    bool allowed = true;
    int gap = 0;
    for (const auto &plane : planes) {
        const LineSet local = marks & plane.all;
        const int k = __builtin_popcountll(local);
        if (k > 4 || (k == 4 && std::find(plane.quartets.begin(), plane.quartets.end(), local)
                                     == plane.quartets.end())) {
            allowed = false;
            break;
        }
        gap += k*(4-k);
    }
    if (allowed) minimum_gap[r] = std::min(minimum_gap[r], gap);
    if (r == 17) return;
    for (unsigned j = next; j < lines.size(); ++j) {
        const LineSet bit = LineSet(1) << j;
        if (marks & bit) test_subsets(marks ^ bit, j+1);
    }
}

void verify_pasch() {
    assert(seen.size() == 4459700 && representatives.size() == 344);
    build_planes();
    minimum_gap.fill(1000);
    for (const auto &entry : representatives) {
        LineSet rainbow = 0;
        const auto &c = entry.second;
        for (unsigned j = 0; j < lines.size(); ++j) {
            const auto &l = lines[j];
            if (c[l[0]] != c[l[1]] && c[l[0]] != c[l[2]] && c[l[1]] != c[l[2]]) {
                rainbow |= LineSet(1) << j;
            }
        }
        assert(__builtin_popcountll(rainbow) == entry.first);
        test_subsets(rainbow, 0);
    }
    assert(minimum_gap[17] == 9 && minimum_gap[18] == 18);
    for (unsigned j = 19; j < minimum_gap.size(); ++j) assert(minimum_gap[j] == 1000);
    std::cout << "Verified the 33/70 marked-line bound on 344 four-color orbits.\n";
}
}

int main(int argc, char **argv) {
    assert(argc == 1 || (argc == 2 && std::string(argv[1]) == "--pasch"));
    check_pasch = argc == 2;
    build_group(Chart{}, 1);
    assert(linear_group.size() == 20160);
    for (int v = 0; v < vectors; ++v) assert(linear_group.front()[v] == v);
    for (int v = 1; v < vectors; ++v) {
        for (int a = 1; a < v; ++a) {
            const int b = a ^ v;
            if (a < b && b < v) {
                const int j = line_count[v]++;
                previous_pair[v][j][0] = a;
                previous_pair[v][j][1] = b;
            }
        }
    }
    color_hyperplane(1, 0, 0, 0);
    assert(visits == 44747435);
    if (check_pasch) {
        verify_pasch();
        return 0;
    }
    assert(visits == 44747435 && seen.size() == 120680 && representatives.size() == 26);
    // Each distinct pair and each line lies in seven of the 31 hyperplanes.
    int best = 31*(cutoff-1)/7;
    for (const auto &entry : representatives) {
        best = std::max(best, entry.first + outside_maximum(entry.second));
    }
    assert(best == 735);
    std::cout << "Verified 7*rainbow + collisions <= " << best
              << " on all five-dimensional four-colorings using "
              << representatives.size() << " hyperplane orbits.\n";
}
