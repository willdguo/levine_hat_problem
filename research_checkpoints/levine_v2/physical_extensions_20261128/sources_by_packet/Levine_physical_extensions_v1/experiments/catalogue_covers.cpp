// Enumerate all physical star multisets with the stated binary cut space.
// Input lines are the nonzero gradient survivors: C id orientations basis...
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

constexpr int full = (1 << 15) - 1;
int weight(int word) { return __builtin_popcount(static_cast<unsigned>(word)); }
int first(int word) { return __builtin_ctz(static_cast<unsigned>(word)); }

struct Basis {
    std::array<int, 15> pivot{};
    int rank = 0;

    void add(int word) {
        for (int i = 14; i >= 0 && word; --i) {
            if (!(word & (1 << i))) continue;
            if (pivot[i]) word ^= pivot[i];
            else { pivot[i] = word; ++rank; return; }
        }
    }

    std::vector<int> span() const {
        std::vector<int> words{0};
        for (int row : pivot) if (row) {
            const int previous = static_cast<int>(words.size());
            for (int i = 0; i < previous; ++i) words.push_back(words[i] ^ row);
        }
        return words;
    }
};

struct Walsh {
    std::array<int, 16> chars{};
    std::array<int, 32768> syndrome{};
    std::array<int, 1024> representatives{};
    std::unordered_map<int, std::array<uint8_t, 1024>> tables;

    Walsh() {
        for (int r = 0; r < 16; ++r)
            for (int v = 1; v < 16; ++v)
                if (weight(v & r) % 2) chars[r] |= 1 << (v - 1);
        Basis gauge;
        for (int word : {chars[1], chars[2], chars[4], chars[8], full}) gauge.add(word);
        if (gauge.rank != 5) throw std::logic_error("incorrect gauge rank");
        for (int w = 0; w <= full; ++w) {
            int reduced = w, index = 0, offset = 0;
            for (int i = 14; i >= 0; --i) {
                if (gauge.pivot[i]) {
                    if (reduced & (1 << i)) reduced ^= gauge.pivot[i];
                } else {
                    index |= ((reduced >> i) & 1) << offset++;
                }
            }
            syndrome[w] = index;
            representatives[index] = reduced;
        }
    }

    const std::array<uint8_t, 1024>& ranges(int cut) {
        auto [it, fresh] = tables.try_emplace(cut);
        if (fresh) for (int o = 0; o < 1024; ++o) {
            int lo = 16, hi = 0;
            for (int w : chars) {
                int d = weight(cut & (representatives[o] ^ w));
                lo = std::min(lo, d);
                hi = std::max(hi, d);
            }
            it->second[o] = static_cast<uint8_t>(hi - lo);
        }
        return it->second;
    }

    uint64_t surviving_orientations(const std::vector<int>& stars) {
        std::array<int, 15> a, b;
        a.fill(-1); b.fill(-1);
        for (int k = 0; k < static_cast<int>(stars.size()); ++k) {
            for (int mask = stars[k]; mask; mask &= mask - 1) {
                int i = first(mask);
                if (a[i] < 0) a[i] = k;
                else if (b[i] < 0) b[i] = k;
                else throw std::logic_error("edge has three endpoints");
            }
        }
        std::array<uint64_t, 1024> sums{};
        const uint64_t half = uint64_t{1} << (stars.size() - 1);
        for (uint64_t x = 0; x < half; ++x) {
            int cut = 0, negative = 0;
            for (int i = 0; i < 15; ++i) {
                if (b[i] < 0) throw std::logic_error("incomplete edge");
                int u = (x >> a[i]) & 1, v = (x >> b[i]) & 1;
                if (u != v) {
                    cut |= 1 << i;
                    if (u < v) negative |= 1 << i;
                }
            }
            const auto& table = ranges(cut);
            const int key = syndrome[negative];
            for (int o = 0; o < 1024; ++o) sums[o] += table[o ^ key];
        }
        uint64_t count = 0;
        for (uint64_t sum : sums) if (160 * sum > 969 * half) ++count;
        return count;
    }
};

struct Covers {
    const Basis& space;
    Walsh& walsh;
    std::vector<int> stars, chosen;
    uint64_t nodes = 0, covers = 0, survivors = 0;

    Covers(const Basis& basis, Walsh& scorer) : space(basis), walsh(scorer) {
        stars = space.span();
        std::sort(stars.begin(), stars.end());
        stars.erase(stars.begin());
        visit(full, full, Basis{});
    }

    void visit(int twice, int open, const Basis& used) {
        ++nodes;
        if (!open) {
            if (used.rank == space.rank) {
                ++covers;
                survivors += walsh.surviving_orientations(chosen);
            }
            return;
        }
        std::vector<int> available;
        std::array<int, 15> degrees{};
        Basis possible = used;
        for (int word : stars) if (!(word & ~open)) {
            available.push_back(word);
            possible.add(word);
            for (int bits = word; bits; bits &= bits - 1) ++degrees[first(bits)];
        }
        if (possible.rank != space.rank) return;
        int pivot = -1;
        uint64_t best = std::numeric_limits<uint64_t>::max();
        for (int bits = open; bits; bits &= bits - 1) {
            const int j = first(bits);
            const uint64_t d = degrees[j];
            if (!d) return;
            const uint64_t branches = (twice & (1 << j)) ? d * (d + 1) / 2 : d;
            if (branches < best) { best = branches; pivot = j; }
        }
        int bit = 1 << pivot;
        available.erase(std::remove_if(available.begin(), available.end(),
            [bit](int w) { return !(w & bit); }), available.end());
        for (size_t i = 0; i < available.size(); ++i) {
            int a = available[i];
            if (twice & bit) {
                for (size_t j = i; j < available.size(); ++j) {
                    int b = available[j];
                    if (!(a & b & ~twice)) extend(twice, open, used, a, b);
                }
            } else extend(twice, open, used, a, 0);
        }
    }

    void extend(int twice, int open, const Basis& used, int a, int b) {
        Basis next = used; next.add(a); next.add(b);
        chosen.push_back(a);
        if (b) chosen.push_back(b);
        int done = ((a | b) & ~twice) | (a & b);
        visit(twice & ~(a | b), open & ~done, next);
        if (b) chosen.pop_back();
        chosen.pop_back();
    }
};

int main() {
    Walsh walsh;
    std::string line;
    while (std::getline(std::cin, line)) {
        std::istringstream row(line);
        std::string tag;
        int id, orientations;
        if (!(row >> tag >> id >> orientations) || tag != "C" || orientations <= 0) return 2;
        Basis space;
        int size = 0, w;
        while (row >> w) {
            if (w <= 0 || w > full) return 2;
            space.add(w); ++size;
        }
        if (!row.eof() || !size || size != space.rank) return 2;
        Covers result(space, walsh);
        std::cout << id << ' ' << space.rank << ' ' << result.covers << ' '
                  << result.nodes << ' ' << result.survivors << '\n';
    }
}
