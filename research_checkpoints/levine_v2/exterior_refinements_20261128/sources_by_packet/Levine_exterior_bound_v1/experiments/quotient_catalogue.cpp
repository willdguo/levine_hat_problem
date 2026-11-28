// Enumerate the GL(4,2) orbits of binary spaces K in the quotient of
// length 15 by the Walsh simplex code, with mean coset-leader weight <169/50.
// The output is read by raw_exteriors.cpp and high_ranks.cpp. The dense marked
// bitset is indexed injectively by all possible reduced row echelon bases.
#include <algorithm>
#include <array>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

using Basis = std::array<uint16_t, 11>;

// Row-reduced basis with each vector stored at its highest set bit.
void insert_vector(Basis &basis, int vector) {
    for (int bit = 10; bit >= 0; --bit) {
        if (vector & (1 << bit)) {
            vector ^= basis[bit];
        }
    }

    if (vector == 0) {
        return;
    }
    int pivot = 31 - __builtin_clz(vector);
    for (int bit = pivot + 1; bit < 11; ++bit) {
        if (basis[bit] & (1 << pivot)) {
            basis[bit] ^= vector;
        }
    }
    basis[pivot] = vector;
}

int move_position(int vector, int generator) {
    if (generator == 0) {
        return (vector >> 1) | ((vector & 1) << 3);
    }
    if (generator == 1) {
        return vector ^ (3 * ((vector & 1) ^ ((vector >> 1) & 1)));
    }
    return vector ^ ((vector & 1) << 1);
}

static uint16_t pack[2048][2048];
static unsigned char offsets_bits[2048][11];
static std::size_t offsets[2048];

struct CompactSet {
    std::vector<uint64_t> words;
    std::size_t count = 0;
    CompactSet(int rank) {
        std::size_t size = 0;
        for (int p = 0; p < 2048; ++p) {
            if (__builtin_popcount(p) == rank) {
                offsets[p] = size;
                int bits = 0;
                for (int i = 0; i < 11; ++i) {
                    if (p >> i & 1) {
                        offsets_bits[p][i] = bits;
                        bits += __builtin_popcount(((1 << i) - 1) & ~p);
                    }
                }
                size += std::size_t(1) << bits;
            }
        }
        std::fprintf(stderr, "Rank %d index sizes %zu; %.1f MB\n", rank, size, size / (8.0e6));
        words.resize((size + 63) / 64);
    }
    bool mark(const Basis &b) {
        int p = 0;
        for (int i = 0; i < 11; ++i) {
            if (b[i]) {
                p |= 1 << i;
            }
        }
        std::size_t off = offsets[p];
        for (int i = 0; i < 11; ++i) {
            if (b[i]) {
                off += std::size_t(pack[p][b[i]]) << offsets_bits[p][i];
            }
        }
        std::size_t ind = off >> 6;
        auto mask = uint64_t(1) << (off & 63);
        if (words[ind] & mask) {
            return false;
        }
        words[ind] |= mask;
        ++count;
        return true;
    }
};

int main() {
    constexpr int cutoff_numerator = 169, cutoff_denominator = 50;
    constexpr std::array<int, 10> expected{1, 12, 130, 1522, 5952, 2541, 269, 18, 1, 0};
    for (int p = 0; p < 2048; ++p) {
        for (int w = 0; w < 2048; ++w) {
            int cid = 0;
            for (int i = 0; i < 11; ++i) {
                if ((p >> i & 1) == 0) {
                    pack[p][w] |= ((w >> i) & 1) << cid;
                    cid++;
                }
            }
        }
    }
    std::array<int, 11> nonbasis_positions{};
    int count = 0;
    std::array<int, 16> simplex{};
    for (int pos = 1; pos <= 15; ++pos) {
        if (pos & (pos - 1)) {
            nonbasis_positions[count++] = pos;
        }
        for (int row = 0; row < 16; ++row) {
            if (__builtin_parity(pos & row)) {
                simplex[row] |= 1 << (pos - 1);
            }
        }
    }

    auto syndrome = [&](int word) {
        int row = 0;
        for (int bit = 0; bit < 4; ++bit) {
            if (word & (1 << ((1 << bit) - 1))) {
                row |= 1 << bit;
            }
        }
        word ^= simplex[row];
        int result = 0;
        for (int bit = 0; bit < 11; ++bit) {
            if (word & (1 << (nonbasis_positions[bit] - 1))) {
                result |= 1 << bit;
            }
        }
        return result;
    };

    int generators[3][2048], weights[2048];
    for (int id = 0; id < 2048; ++id) {
        int word = 0;
        for (int bit = 0; bit < 11; ++bit) {
            if (id & (1 << bit)) {
                word |= 1 << (nonbasis_positions[bit] - 1);
            }
        }
        weights[id] = 16;
        for (int row : simplex) {
            weights[id] = std::min(weights[id], __builtin_popcount(word ^ row));
        }
        for (int gen = 0; gen < 3; ++gen) {
            int image = 0;
            for (int pos = 1; pos <= 15; ++pos) {
                if (word & (1 << (pos - 1))) {
                    image |= 1 << (move_position(pos, gen) - 1);
                }
            }
            generators[gen][id] = syndrome(image);
        }
    }

    std::vector<Basis> representatives(1, Basis{});
    // Averaging over the hyperplanes of a nonzero space yields a hyperplane
    // with mean no larger than the full mean, since the leader of zero is 0.
    // Therefore every candidate has a parent in the preceding candidate list.
    for (int rank = 1; rank <= 9; ++rank) {
        CompactSet marked(rank);
        std::vector<Basis> children;
        for (const Basis &basis : representatives) {
            std::vector<int> members{0};
            int pivots = 0;
            for (int bit = 0; bit < 11; ++bit) {
                if (basis[bit] == 0) {
                    continue;
                }
                pivots |= 1 << bit;
                int size = members.size();
                for (int i = 0; i < size; ++i) {
                    members.push_back(members[i] ^ basis[bit]);
                }
            }
            int total_weight = 0;
            for (int v : members) {
                total_weight += weights[v];
            }

            // One representative of each nonzero coset of the current space.
            for (int next = 1; next < 2048; ++next) {
                if (next & pivots) {
                    continue;
                }
                int sum = total_weight;
                for (int v : members) {
                    sum += weights[next ^ v];
                }
                if (cutoff_denominator * sum >= cutoff_numerator * 2 * int(members.size())) {
                    continue;
                }
                Basis child = basis;
                insert_vector(child, next);
                if (!marked.mark(child)) {
                    continue;
                }
                children.push_back(child);
                std::printf("%d %d", rank, sum);
                for (int v : child) {
                    if (v) {
                        std::printf(" %d", v);
                    }
                }
                std::puts("");

                std::vector<Basis> orbit{child};
                for (size_t i = 0; i < orbit.size(); ++i) {
                    for (int gen = 0; gen < 3; ++gen) {
                        Basis image{};
                        for (int v : orbit[i]) {
                            if (v) {
                                insert_vector(image, generators[gen][v]);
                            }
                        }
                        if (marked.mark(image)) {
                            orbit.push_back(image);
                        }
                    }
                }
            }
        }
        std::fprintf(stderr, "Rank %d: %zu orbits, %zu spaces\n", rank, children.size(),
                     marked.count);
        if (children.size() != static_cast<size_t>(expected[rank])) {
            return 1;
        }
        if (children.empty()) {
            break;
        }
        representatives.swap(children);
    }
}
