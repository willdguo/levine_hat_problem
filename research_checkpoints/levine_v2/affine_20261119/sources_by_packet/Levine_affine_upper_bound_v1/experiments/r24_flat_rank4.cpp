// List the GL(4,2)-orbits of syndrome spaces whose mean coset-leader
// weight is at most 27/10, or 14/5 when requested, for the punctured
// 15-position simplex code.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <unordered_set>
#include <vector>

using Basis = std::array<uint16_t, 11>;

struct BasisHash {
    size_t operator()(const Basis &basis) const {
        size_t hash = 0;
        for (int vector : basis)
            hash = hash * 1481399 + vector;
        return hash;
    }
};

// Row-reduced basis with each vector stored at its highest set bit.
void insert_vector(Basis &basis, int vector) {
    for (int bit = 10; bit >= 0; --bit)
        if (vector & (1 << bit))
            vector ^= basis[bit];

    if (vector == 0)
        return;
    int pivot = 31 - __builtin_clz(vector);
    for (int bit = pivot + 1; bit < 11; ++bit)
        if (basis[bit] & (1 << pivot))
            basis[bit] ^= vector;
    basis[pivot] = vector;
}

int move_position(int vector, int generator) {
    if (generator == 0)
        return (vector >> 1) | ((vector & 1) << 3);
    if (generator == 1)
        return vector ^ (3 * ((vector & 1) ^ ((vector >> 1) & 1)));
    return vector ^ ((vector & 1) << 1);
}

int main(int argc, char **argv) {
    if (argc > 2 || (argc == 2 && std::strcmp(argv[1], "--fourteen-fifths") != 0))
        return 2;
    const int cutoff_tenths = argc == 2 ? 28 : 27;
    std::array<int, 11> nonbasis_positions{};
    int count = 0;
    std::array<int, 16> simplex{};
    for (int pos = 1; pos <= 15; ++pos) {
        if (pos & (pos - 1))
            nonbasis_positions[count++] = pos;
        for (int row = 0; row < 16; ++row)
            if (__builtin_parity(pos & row))
                simplex[row] |= 1 << (pos - 1);
    }

    auto syndrome = [&](int word) {
        int row = 0;
        for (int bit = 0; bit < 4; ++bit)
            if (word & (1 << ((1 << bit) - 1)))
                row |= 1 << bit;
        word ^= simplex[row];
        int result = 0;
        for (int bit = 0; bit < 11; ++bit)
            if (word & (1 << (nonbasis_positions[bit] - 1)))
                result |= 1 << bit;
        return result;
    };

    int generators[3][2048], weights[2048];
    for (int id = 0; id < 2048; ++id) {
        int word = 0;
        for (int bit = 0; bit < 11; ++bit)
            if (id & (1 << bit))
                word |= 1 << (nonbasis_positions[bit] - 1);
        weights[id] = 16;
        for (int row : simplex)
            weights[id] = std::min(weights[id], __builtin_popcount(word ^ row));
        for (int gen = 0; gen < 3; ++gen) {
            int image = 0;
            for (int pos = 1; pos <= 15; ++pos)
                if (word & (1 << (pos - 1)))
                    image |= 1 << (move_position(pos, gen) - 1);
            generators[gen][id] = syndrome(image);
        }
    }

    std::vector<Basis> representatives(1, Basis{});
    for (int rank = 1; rank <= 11; ++rank) {
        std::unordered_set<Basis, BasisHash> marked;
        std::vector<Basis> children;
        for (const Basis &basis : representatives) {
            std::vector<int> members{0};
            int pivots = 0;
            for (int bit = 0; bit < 11; ++bit) {
                if (basis[bit] == 0)
                    continue;
                pivots |= 1 << bit;
                int size = members.size();
                for (int i = 0; i < size; ++i)
                    members.push_back(members[i] ^ basis[bit]);
            }
            int total_weight = 0;
            for (int v : members)
                total_weight += weights[v];

            // One representative of each nonzero coset of the current space.
            for (int next = 1; next < 2048; ++next) {
                if (next & pivots)
                    continue;
                int sum = total_weight;
                for (int v : members)
                    sum += weights[next ^ v];
                if (10 * sum > cutoff_tenths * 2 * int(members.size()))
                    continue;
                Basis child = basis;
                insert_vector(child, next);
                if (!marked.insert(child).second)
                    continue;
                children.push_back(child);
                std::printf("%d %d", rank, sum);
                for (int v : child)
                    if (v)
                        std::printf(" %d", v);
                std::puts("");

                std::vector<Basis> orbit{child};
                for (size_t i = 0; i < orbit.size(); ++i) {
                    for (int gen = 0; gen < 3; ++gen) {
                        Basis image{};
                        for (int v : orbit[i])
                            if (v)
                                insert_vector(image, generators[gen][v]);
                        if (marked.insert(image).second)
                            orbit.push_back(image);
                    }
                }
            }
        }
        std::fprintf(stderr, "Rank %d: %zu orbits, %zu spaces\n",
                     rank, children.size(), marked.size());
        if (children.empty())
            break;
        representatives.swap(children);
    }
}
