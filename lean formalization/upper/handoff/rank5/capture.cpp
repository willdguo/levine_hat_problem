// Check all fifteen active positions at the strict raw cutoff 323/100.
// The inputs are catalogue_quotients.cpp output and the published raw_weights.txt.
// Optional inclusive first/last quotient indices split a run into independent
// pieces. The last optional argument (14 or 15) selects one active-word case.
// A failed check prints a physical oriented graph and returns a nonzero status.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>

using Basis = std::array<int, 15>;
constexpr int full = (1 << 15) - 1;
std::array<int, 16> simplex{};

void insert(Basis &basis, int word) {
    for (int i = 14; i >= 0; --i) {
        if (word >> i & 1) {
            word ^= basis[i];
        }
    }
    if (!word) {
        return;
    }
    int pivot = 31 - __builtin_clz(word);
    for (int &row : basis) {
        if (row >> pivot & 1) {
            row ^= word;
        }
    }
    basis[pivot] = word;
}
std::vector<int> span(const std::vector<int> &generators) {
    std::vector<int> words{0};
    for (int g : generators) {
        size_t n = words.size();
        for (size_t i = 0; i < n; ++i) {
            words.push_back(words[i] ^ g);
        }
    }
    return words;
}
int lift(int s) {
    int word = 0, k = 0;
    for (int v = 1; v < 16; ++v) {
        if (v & (v - 1)) {
            word |= ((s >> k) & 1) << (v - 1);
            ++k;
        }
    }
    return word;
}
struct Mix {
    int64_t mass;
    std::array<int64_t, 15> weight;
};
std::vector<Mix> bank;
long long checked_orientations = 0, unresolved = 0, physical_covers = 0;
std::vector<std::vector<int>> normal_spaces;
void initialize() {
    for (int a = 0; a < 16; ++a) {
        for (int v = 1; v < 16; ++v) {
            simplex[a] |= __builtin_parity(a & v) << (v - 1);
        }
    }
    std::set<int> seen{1};
    normal_spaces.push_back({});
    for (size_t i = 0; i < normal_spaces.size(); ++i) {
        const auto normals = normal_spaces[i];
        const auto members = span(normals);
        for (int a = 1; a < 16; ++a) {
            int mask = 0;
            for (int h : members) {
                mask |= (1 << h) | (1 << (a ^ h));
            }
            if (seen.insert(mask).second) {
                auto more = normals;
                more.push_back(a);
                normal_spaces.push_back(more);
            }
        }
    }
    assert(normal_spaces.size() == 67);
}
constexpr int dual_count = 225;
std::array<std::array<uint8_t, dual_count>, 32768> weighted{};
// best is the largest intersection with a nonzero Walsh support. covered
// is the union of all intersections attaining that maximum.
struct CutInfo {
    uint16_t covered;
    uint8_t best;
};
std::array<CutInfo, 32768> cut_info{};
int current_orbit = 0;
std::ofstream uniform_layouts, signed_rows;
struct SignedContext {
    static constexpr int BITS = 1024;
    std::array<int, 32768> syndrome{};
    std::array<int, BITS> representative{};
    std::vector<std::array<uint8_t, BITS>> table;
    std::vector<bool> ready;
    std::array<int, 32768> penalty{};
    SignedContext() : table(32768), ready(32768) {}
    void initialize() {
        std::array<int, 15> basis{};
        for (int u : {simplex[1], simplex[2], simplex[4], simplex[8], 32767}) {
            for (int j = 14; j >= 0; --j) {
                if (u >> j & 1) {
                    if (basis[j]) {
                        u ^= basis[j];
                    } else {
                        basis[j] = u;
                        break;
                    }
                }
            }
        }
        for (int w = 0; w < 32768; ++w) {
            int c = w, sy = 0, k = 0;
            for (int j = 14; j >= 0; --j) {
                if (basis[j]) {
                    if (c >> j & 1) {
                        c ^= basis[j];
                    }
                } else {
                    sy |= ((c >> j) & 1) << k;
                    ++k;
                }
            }
            syndrome[w] = sy;
            representative[sy] = c;
            int best = 0, covered = 0;
            for (int r = 1; r < 16; ++r) {
                int cut = w & simplex[r], val = __builtin_popcount(cut);
                if (val > best) {
                    best = val;
                    covered = cut;
                } else if (val == best) {
                    covered |= cut;
                }
            }
            cut_info[w] = {static_cast<uint16_t>(covered), static_cast<uint8_t>(best)};
        }
    }
    // Store twice the support with exterior weights for each of the following:
    // one normal, two equally weighted normals, and all four normals whose
    // exteriors contain two prescribed distinct words a,b. In the last case
    // the doubled weight is 1+1_a+1_b-1_{a+b}.
    void prepare_duals() {
        for (int c = 0; c <= full; ++c) {
            auto &row = weighted[c];
            int i = 0;
            for (int a = 1; a < 16; ++a) {
                row[i++] = 2 * cut_info[c & simplex[a]].best;
            }
            for (int a = 1; a < 16; ++a) {
                for (int b = 1; b < a; ++b) {
                    int best = 0;
                    for (int u = 1; u < 16; ++u) {
                        int z = c & simplex[u];
                        best = std::max(best, __builtin_popcount(z & simplex[a]) +
                                                  __builtin_popcount(z & simplex[b]));
                    }
                    row[i++] = best;
                }
            }
            for (int a = 1; a < 16; ++a) {
                for (int b = 1; b < a; ++b) {
                    int ma = 1 << (a - 1), mb = 1 << (b - 1), mz = 1 << ((a ^ b) - 1), best = 0;
                    for (int u = 1; u < 16; ++u) {
                        int z = c & simplex[u];
                        int val = __builtin_popcount(z) + !!(z & ma) + !!(z & mb) - !!(z & mz);
                        best = std::max(best, val);
                    }
                    row[i++] = best;
                }
            }
            assert(i == dual_count);
        }
    }
    // For a fixed X cut, average the maximized character sum over x and -x.
    // This produces the range of the 16 listed Hamming intersections. Adding
    // a Walsh row or the all-ones word to an orientation preserves this range.
    void prepare(int cut) {
        if (ready[cut]) {
            return;
        }
        ready[cut] = true;
        for (int o = 0; o < BITS; ++o) {
            int lo = 16, hi = 0;
            for (int b : simplex) {
                int val = __builtin_popcount(cut & (b ^ representative[o]));
                lo = std::min(lo, val);
                hi = std::max(hi, val);
            }
            table[cut][o] = hi - lo;
            penalty[cut] += cut_info[cut].best - (hi - lo);
        }
    }
    int register_graph(const std::vector<int> &inc, int active_mask) {
        bool fully_active = active_mask == full;
        int a[15], b[15];
        std::fill(a, a + 15, -1);
        std::fill(b, b + 15, -1);
        for (int i = 0; i < (int)inc.size(); ++i) {
            for (int p = 0; p < 15; ++p) {
                if (inc[i] >> p & 1) {
                    if (a[p] < 0) {
                        a[p] = i;
                    } else {
                        b[p] = i;
                    }
                }
            }
        }
        int count = 1 << (inc.size() - 1);
        // On a crossed edge its sign bit is the X bit of its second endpoint,
        // so both the cut and the sign syndrome are linear in the X word.
        std::vector<int> keys(inc.size());
        for (int e = 0; e < 15; ++e) {
            if (b[e] >= 0) {
                keys[b[e]] ^= syndrome[1 << e];
            }
        }
        struct Entry {
            int cut, key;
        };
        static std::vector<Entry> entries;
        static std::vector<int> order;
        entries.resize(count);
        order.resize(count);
        entries[0] = {0, 0};
        order[0] = 0;
        int raw_upper = 0;
        for (int x = 1; x < count; ++x) {
            int j = __builtin_ctz(x);
            auto prev = entries[x & (x - 1)];
            int cut = prev.cut ^ inc[j];
            int key = prev.key ^ keys[j];
            entries[x] = {cut, key};
            order[x] = x;
            prepare(cut);
            raw_upper += cut_info[cut].best;
        }
        // Each oriented sum equals the unsigned sum minus nonnegative losses.
        // Stop checking an orientation as soon as it cannot exceed the cutoff.
        int budget = raw_upper - (fully_active ? 6 * count : 25 * count / 4) - 1;
        if (budget < 0) {
            return 0;
        }
        std::sort(order.begin(), order.end(), [&](int a, int b) {
            return penalty[entries[a].cut] > penalty[entries[b].cut];
        });
        std::array<int, BITS> active{}, loss{};
        int n = BITS;
        for (int j = 0; j < BITS; ++j) {
            active[j] = j;
        }
        for (int x : order) {
            auto [c, k] = entries[x];
            if (!penalty[c]) {
                break;
            }
            const auto &val = table[c];
            int next = 0, top = cut_info[c].best;
            for (int j = 0; j < n; ++j) {
                int o = active[j];
                int t = loss[o] + top - val[k ^ o];
                loss[o] = t;
                if (t <= budget) {
                    active[next++] = o;
                }
            }
            n = next;
            if (!n) {
                return 0;
            }
        }
        // A surviving orientation on 14 words would exceed the claimed 25/4.
        // On 15 words test each survivor with the weighted exterior certificates.
        // The Walsh transform evaluates all 16 character sums exactly.
        uniform_layouts << current_orbit << ' ' << n;
        for (auto t: inc) uniform_layouts << ' ' << t;
        uniform_layouts << '\n';
        int survivors = n;
        for (int j = 0; j < n; ++j) {
            int o = active[j];
            ++checked_orientations;
            bool certified = false;
            if (fully_active) {
                for (const auto &mix : bank) {
                    int64_t aggregate = 0;
                    for (const Entry &entry : entries) {
                        std::array<int64_t, 16> u{};
                        int signs = representative[o ^ entry.key];
                        for (int v = entry.cut; v; v &= v - 1) {
                            int pos = __builtin_ctz(v);
                            u[pos + 1] = ((signs >> pos & 1) ? -1 : 1) * mix.weight[pos];
                        }
                        for (int step = 1; step < 16; step *= 2) {
                            for (int lo = 0; lo < 16; lo += 2 * step) {
                                for (int i = 0; i < step; ++i) {
                                    int64_t q = u[lo + i], r = u[lo + i + step];
                                    u[lo + i] = q + r;
                                    u[lo + i + step] = q - r;
                                }
                            }
                        }
                        auto mm = std::minmax_element(u.begin(), u.end());
                        aggregate += *mm.second - *mm.first;
                    }
                    if (5 * (__int128)aggregate <= 32 * (__int128)mix.mass * count) {
                        certified = true;
                        break;
                    }
                }
            }
            if (!certified) {
                signed_rows << current_orbit << ' ' << o;
                for (auto t: inc) signed_rows << ' ' << t;
                signed_rows << '\n';
                ++unresolved;
                std::cout << o << ' ' << (raw_upper - loss[o]) << ' ' << count;
                for (int row : inc) {
                    std::cout << ' ' << row;
                }
                std::cout << '\n';
            }
        }
        return survivors;
    }
};
SignedContext context;

void check_orbit(const std::vector<int> &quotient, int leader_sum, int active) {
    std::vector<int> directions{simplex[1], simplex[2], simplex[4], simplex[8]};
    for (int s : quotient) {
        directions.push_back(lift(s));
    }
    const auto preimage = span(directions);
    std::array<std::vector<int>, 15> incident;
    for (int i = 1; i < int(preimage.size()); ++i) {
        for (int j = 0; j < 15; ++j) {
            if (preimage[i] >> j & 1) {
                incident[j].push_back(i);
            }
        }
    }
    const int dim = directions.size(), sz = preimage.size();
    assert(dim <= 11);
    std::array<int, 32768> support{};
    std::vector<std::vector<int>> choices(32768);
    std::array<unsigned char, 32768> prepared{};
    int full_index = -1;
    for (int k = 1; k < sz; ++k) {
        support[preimage[k]] = preimage[k];
        if (preimage[k] == active) {
            full_index = k;
        }
    }
    for (int i = 1; i < 16; ++i) {
        int plane = full ^ simplex[i];
        if (!(2 * __builtin_popcount(active & plane) % 4)) {
            continue;
        }
        bool divisible = true;
        for (int w : preimage) {
            if (!(w & ~active) && __builtin_popcount(w & plane) % 4) {
                divisible = false;
                break;
            }
        }
        if (divisible) {
            return;
        }
    }
    for (int i = 0; i < 15; ++i) {
        for (int s = 0; s <= full; ++s) {
            if (s >> i & 1) {
                support[s] |= support[s ^ (1 << i)];
            }
        }
    }
    auto key_of = [&](const Basis &rows) {
        uint64_t k = 0;
        if (dim <= 10) {
            for (int i = 0; i < dim; ++i) {
                k |= uint64_t(rows[i]) << (i * (i + 1) / 2);
            }
            return k;
        }
        int bit = dim;
        for (int i = 0; i < dim; ++i) {
            if (rows[i]) {
                k |= uint64_t(1) << i;
            }
        }
        for (int i = 0; i < dim; ++i) {
            if (rows[i]) {
                for (int j = 0; j < i; ++j) {
                    if (!rows[j]) {
                        k |= uint64_t((rows[i] >> j) & 1) << bit;
                        ++bit;
                    }
                }
            }
        }
        return k;
    };
    // Character orthogonality gives E_C f = (sum of these unnormalized
    // transform coefficients over the annihilator of C) / |preimage|.
    constexpr int fs = 16 + dual_count;
    std::vector<std::array<int32_t, fs>> ft(sz);
    for (int i = 0; i < sz; ++i) {
        int word = preimage[i];
        auto info = cut_info[word];
        ft[i][0] = info.best;
        for (int j = 0; j < 15; ++j) {
            ft[i][1 + j] = (info.covered >> j) & 1;
        }
        for (int j = 0; j < dual_count; ++j) {
            ft[i][16 + j] = weighted[word][j];
        }
    }
    for (int step = 1; step < sz; step *= 2) {
        for (int lo = 0; lo < sz; lo += 2 * step) {
            for (int i = 0; i < step; ++i) {
                auto &a = ft[lo + i];
                auto &b = ft[lo + i + step];
                for (int j = 0; j < fs; ++j) {
                    int x = a[j], y = b[j];
                    a[j] = x + y;
                    b[j] = x - y;
                }
            }
        }
    }
    std::array<bool, 2048> forbidden{};
    int hole_column = 0;
    for (int j = 0; j < 15; ++j) {
        int col = 0;
        for (int i = 0; i < dim; ++i) {
            col |= ((directions[i] >> j) & 1) << i;
        }
        if (active >> j & 1) {
            forbidden[col] = true;
        } else {
            hole_column = col;
        }
    }
    std::array<int, 32768> word_index{};
    word_index.fill(-1);
    for (int i = 0; i < sz; ++i) {
        word_index[preimage[i]] = i;
    }
    static std::vector<std::array<int, 15>> gl;
    if (gl.empty()) {
        for (int a = 1; a < 16; ++a) {
            for (int b = 1; b < 16; ++b) {
                if (b != a) {
                    for (int c = 1; c < 16; ++c) {
                        if (c != a && c != b && c != (a ^ b)) {
                            for (int d = 1; d < 16; ++d) {
                                bool allowed = true;
                                for (int v : span({a, b, c})) {
                                    if (v == d) {
                                        allowed = false;
                                    }
                                }
                                if (!allowed) {
                                    continue;
                                }
                                std::array<int, 15> perm{};
                                int i = 0;
                                const auto words = span({a, b, c, d});
                                for (int u = 1; u < 16; ++u) {
                                    perm[i++] = 1 << (words[u] - 1);
                                }
                                gl.push_back(perm);
                            }
                        }
                    }
                }
            }
        }
    }
    auto moved = [](int row, const std::array<int, 15> &perm) {
        int result = 0;
        for (; row; row &= row - 1) {
            result |= perm[__builtin_ctz(row)];
        }
        return result;
    };
    // A change of chart coordinates merely permutes the available exteriors.
    // Keep one first pair of vertex incidences under the stabilizer that
    // preserves the preimage, active set, and chosen pivot.
    std::vector<const std::array<int, 15> *> stabilizer;
    std::array<int, 15> fixed{};
    for (const auto &perm : gl) {
        bool good = moved(active, perm) == active;
        for (int k = 4; k < dim; ++k) {
            if (word_index[moved(directions[k], perm)] < 0) {
                good = false;
                break;
            }
        }
        if (good) {
            stabilizer.push_back(&perm);
            for (int k = 0; k < 15; ++k) {
                fixed[k] += perm[k] == (1 << k);
            }
        }
    }
    for (int k = 0; k < 15; ++k) {
        if (!(active >> k & 1)) {
            fixed[k] = -1;
        }
    }
    int rootpivot = std::max_element(fixed.begin(), fixed.end()) - fixed.begin();
    std::vector<std::vector<int>> row_images;
    for (const auto *perm : stabilizer) {
        if ((*perm)[rootpivot] == (1 << rootpivot)) {
            row_images.emplace_back(sz);
            for (int i = 1; i < sz; ++i) {
                row_images.back()[i] = word_index[moved(preimage[i], *perm)];
            }
        }
    }
    std::vector<uint8_t> seen_pair(sz * sz, 0);
    auto new_pair = [&](int x, int y) {
        if (seen_pair[x * sz + y]) {
            return false;
        }
        for (const auto &im : row_images) {
            int i = im[x], j = im[y];
            if (j < i) {
                std::swap(i, j);
            }
            seen_pair[i * sz + j] = 1;
        }
        return true;
    };
    std::unordered_map<uint64_t, bool> space_cache;
    std::vector<int> graph;
    long long total = 0, good_covers = 0, signed_candidates = 0;
    const int qr = quotient.size();
    auto reduce = [](int w, const Basis &basis) {
        for (int i = 10; i >= 0; --i) {
            if (w >> i & 1) {
                w ^= basis[i];
            }
        }
        return w;
    };
    // A connected realization of the same cut space has m+1 distinct vertex
    // rows when m>=2. The zero word contributes an extra distance 8. A vertex
    // of degree d<4 contributes at least 8-2d beyond its coset-leader weight.
    auto admissible_rank = [&](int m) {
        if (m < qr || m > dim) {
            return false;
        }
        int edges = __builtin_popcount(active);
        int added = 8 + (m >= 2 ? std::max(0, 8 * (m + 1) - 4 * edges) : 0);
        int dist = (leader_sum << (m - qr)) + added;
        return active == full ? 2 * dist < 7 * (1 << m) : 2 * dist < 5 * (1 << m);
    };
    auto costly = [&](const std::array<int, 16> &terms, int n) {
        if (hole_column &&
            std::find(terms.begin(), terms.begin() + n, hole_column) == terms.begin() + n) {
            return false;
        }
        int sum = 0;
        for (int i = 0; i < n; ++i) {
            sum += ft[terms[i]][0];
        }
        if (active != full) {
            return 4 * sum > 25 * sz;
        }
        if (sum <= 6 * sz) {
            return false;
        }
        for (int j = 1; j < 16; ++j) {
            int x = sum;
            for (int i = 0; i < n; ++i) {
                x += ft[terms[i]][j];
            }
            if (5 * x <= 32 * sz) {
                return false;
            }
        }
        std::array<int32_t, dual_count> sums{};
        for (int i = 0; i < n; ++i) {
            for (int j = 0; j < dual_count; ++j) {
                sums[j] += ft[terms[i]][16 + j];
            }
        }
        for (auto x : sums) {
            if (5 * x <= 32 * sz) {
                return false;
            }
        }
        return true;
    };
    // Every annihilator projects injectively onto the four simplex-dual bits.
    // Enumerate its 67 possible images, then all lifts of a fixed image basis.
    bool quotient_possible = false;
    for (const auto &normals : normal_spaces) {
        int m = dim - normals.size();
        if (!admissible_rank(m)) {
            continue;
        }
        std::array<int, 16> terms{};
        auto possible = [&](auto &&self, int depth, int n) -> bool {
            if (depth == int(normals.size())) {
                return costly(terms, n);
            }
            for (int g = normals[depth]; g < sz; g += 16) {
                bool good = true;
                for (int i = 0; i < n; ++i) {
                    int h = g ^ terms[i];
                    if (forbidden[h]) {
                        good = false;
                        break;
                    }
                    terms[n + i] = h;
                }
                if (good && self(self, depth + 1, 2 * n)) {
                    return true;
                }
            }
            return false;
        };
        if (possible(possible, 0, 1)) {
            quotient_possible = true;
            break;
        }
    }
    if (!quotient_possible) {
        return;
    }
    auto candidate = [&](const Basis &basis, int rank) {
        if (!admissible_rank(rank)) {
            return false;
        }
        auto [it, won] = space_cache.emplace(key_of(basis), false);
        if (!won) {
            return it->second;
        }
        if (full_index >= 0 && !reduce(full_index, basis)) {
            return false;
        }
        int n = 1;
        std::array<int, 16> terms{};
        for (int i = 0; i < dim; ++i) {
            if (!basis[i]) {
                int h = 1 << i;
                for (int j = i + 1; j < dim; ++j) {
                    h |= ((basis[j] >> i) & 1) << j;
                }
                for (int k = 0; k < n; ++k) {
                    int t = h ^ terms[k];
                    if (!(t & 15) || forbidden[t]) {
                        return false;
                    }
                    terms[n + k] = t;
                }
                n *= 2;
            }
        }
        if (!costly(terms, n)) {
            return false;
        }
        it->second = true;
        return true;
    };

    // A final physical cut space must contain every star added so far. In
    // codimension at most three, all spaces extending their span are cheap
    // to enumerate and cache. Discard a branch only if none passes the
    // original unsigned necessary tests for a completed physical cover.
    std::unordered_map<uint64_t, bool> potential_cache;
    auto viable = [&](auto &&self, const Basis &rows, int rank) -> bool {
        if (full_index >= 0 && !reduce(full_index, rows)) return false;
        if (dim-rank > 3) return true;
        uint64_t key = key_of(rows);
        auto known = potential_cache.find(key);
        if (known != potential_cache.end()) return known->second;
        bool okay = candidate(rows, rank);
        if (!okay && rank < dim) {
            std::array<int, 8> free{};
            int count = 1;
            for (int j = 0; j < dim; ++j) {
                if (rows[j]) continue;
                for (int i = 0; i < count; ++i) free[count+i] = free[i] ^ (1 << j);
                count *= 2;
            }
            for (int i = 1; i < count && !okay; ++i) {
                Basis child = rows;
                insert(child, free[i]);
                okay = self(self, child, rank+1);
            }
        }
        potential_cache.emplace(key, okay);
        return okay;
    };
    // A physical vertex contributes one nonzero incidence row. Every active
    // position needs exactly two incidences, including parallel edges. When
    // two rows at a pivot are still needed, try them in nondecreasing order.
    auto visit = [&](auto &&self, int twice, int uncovered, const Basis &basis, int rank,
                     int first) -> void {
        if (!uncovered) {
            ++total;
            if (candidate(basis, rank)) {
                ++good_covers;
                signed_candidates += context.register_graph(graph, active);
            }
            return;
        }
        const int pivot = graph.size() < 2 ? rootpivot : __builtin_ctz(uncovered);
        if (!prepared[uncovered] && graph.size() >= 2) {
            prepared[uncovered] = true;
            for (int idx : incident[pivot]) {
                if (!(preimage[idx] & ~uncovered)) {
                    choices[uncovered].push_back(idx);
                }
            }
        }
        const auto &candidates = graph.size() < 2 ? incident[pivot] : choices[uncovered];
        for (int index : candidates) {
            int word = preimage[index];
            if (index < first || (word & ~uncovered)) {
                continue;
            }
            if (graph.size() == 1 && !new_pair(word_index[graph[0]], index)) {
                continue;
            }
            int remaining = uncovered & ~(word & ~twice);
            if (support[remaining] != remaining) {
                continue;
            }
            Basis next = basis;
            int nr = rank;
            if (reduce(index, next)) {
                insert(next, index);
                ++nr;
                // The published rank-four survey counts branches before this rank-five pruning step.
#ifndef LEVINE_RANK4_UNPRUNED
                if (!viable(viable, next, nr)) continue;
#endif
            }
            int lower = ((remaining >> pivot) & 1) ? index : 0;
            graph.push_back(word);
            self(self, twice & ~word, remaining, next, nr, lower);
            graph.pop_back();
        }
    };
    visit(visit, active, active, Basis{}, 0, 0);
    physical_covers += good_covers;
    if (active == full) {
        std::cerr << current_orbit << " covers " << total << " signed checks "
                  << signed_candidates << " graph candidates " << good_covers << " stabilizer "
                  << row_images.size() << '\n';
    }
}
int main(int argc, char **argv) {
    if (argc != 6) {
        std::cerr << "usage: verify catalogue bank [first] [last] [active-count]\n";
        return 2;
    }
    std::ifstream catalogue(argv[1]), prices(argv[2]);
    if (!catalogue || !prices) {
        return 2;
    }
    uniform_layouts.open("uniform.tsv");
    signed_rows.open("signed.tsv");
    initialize();
    context.initialize();
    context.prepare_duals();
    std::string line;
    while (std::getline(prices, line)) {
        std::istringstream input(line);
        Mix m{};
        int64_t q;
        for (int a = 1; a < 16; ++a) {
            if (!(input >> q) || q < 0 || q > 100000000) {
                return 2;
            }
            m.mass += q;
            for (int v = 1; v < 16; ++v) {
                if (__builtin_parity(a & v)) {
                    m.weight[v - 1] += q;
                }
            }
        }
        if (m.mass <= 0 || m.mass > 100000000 || input >> q) {
            return 2;
        }
        bank.push_back(m);
    }
    int first = argc > 3 ? std::atoi(argv[3]) : 0, last = argc > 4 ? std::atoi(argv[4]) : 2000000000;
    int only = argc > 5 ? std::atoi(argv[5]) : 0, id = 0;
    if (first < 0 || first > last || only != 15) {
        return 2;
    }
    std::array<int, 9> orbit_counts{};
    while (std::getline(catalogue, line)) {
        current_orbit = id++;
        std::istringstream input(line);
        int r, w, v;
        input >> r >> w;
        std::vector<int> basis;
        while (input >> v) {
            basis.push_back(v);
        }
        if (int(basis.size()) != r || r < 1 || r > 8) {
            return 2;
        }
        ++orbit_counts[r];
        if (current_orbit < first || current_orbit > last) {
            continue;
        }
        if (r > 5) return 2;
        if (only != 15 && 2 * w < 5 * (1 << r)) {
            for (int j = 0; j < 15; ++j) {
                check_orbit(basis, w, full ^ (1 << j));
            }
        }
        if (only != 14 && 2 * w < 7 * (1 << r)) {
            check_orbit(basis, w, full);
        }
    }
    if (last >= id) return 2;
    std::cerr << "checked " << checked_orientations << " orientations on " << physical_covers
              << " undirected graph candidates; unresolved " << unresolved << '\n';
    return unresolved ? 1 : 0;
}
