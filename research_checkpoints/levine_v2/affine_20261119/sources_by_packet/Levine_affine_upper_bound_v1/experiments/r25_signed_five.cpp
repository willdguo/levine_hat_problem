// Exact five-output test for the syndrome spaces printed by r24_flat_rank4.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <sstream>
#include <string>
#include <vector>

using Basis = std::array<int, 15>;
constexpr int full = (1 << 15) - 1;
constexpr int frame_count = 168;
using FrameValues = std::array<uint16_t, frame_count>;
std::array<int, 16> simplex{};
std::array<FrameValues, 1 << 15> distances{};
long long covers = 0;
long long cut_spaces = 0;
bool attained = false;

void insert(Basis& basis, int word) {
    for (int bit = 14; bit >= 0; --bit) {
        if ((word >> bit) & 1)
            word ^= basis[bit];
    }
    if (!word)
        return;
    int pivot = 31 - __builtin_clz(word);
    for (int& row : basis) {
        if ((row >> pivot) & 1)
            row ^= word;
    }
    basis[pivot] = word;
}

std::vector<int> span(const std::vector<int>& generators) {
    std::vector<int> words{0};
    for (int generator : generators) {
        int size = words.size();
        for (int i = 0; i < size; ++i)
            words.push_back(words[i] ^ generator);
    }
    return words;
}

void initialize_distances() {
    for (int r = 0; r < 16; ++r)
        for (int v = 1; v <= 15; ++v)
            if (__builtin_parity(r & v))
                simplex[r] |= 1 << (v - 1);

    std::set<int> frames;
    for (int a = 1; a <= 15; ++a)
        for (int b = a + 1; b <= 15; ++b)
            for (int c = b + 1; c <= 15; ++c)
                for (int d = c + 1; d <= 15; ++d) {
                    auto words = span({a,b,c,d});
                    if (std::set<int>(words.begin(), words.end()).size() != 16)
                        continue;
                    std::array<int, 5> colors{0,a,b,c,d};
                    int mask = 0;
                    for (int u : colors)
                        for (int v : colors)
                            if (u < v)
                                mask |= 1 << (u ^ v);
                    frames.insert(mask);
                }
    assert(frames.size() == frame_count);
    int index = 0;
    for (int frame : frames) {
        for (int word = 0; word <= full; ++word) {
            int best = 15;
            for (int r = 1; r <= 15; ++r)
                if ((frame >> r) & 1)
                    best = std::min(best, __builtin_popcount(word ^ simplex[r]));
            distances[word][index] = best;
        }
        ++index;
    }
}

void check_cut_space(const Basis& basis) {
    std::vector<int> generators;
    for (int row : basis)
        if (row)
            generators.push_back(row);
    auto cuts = span(generators);
    // All cases have preimage dimension at most 4+5. Sums fit in uint16_t.
    assert(cuts.size() <= 512);
    FrameValues totals{};
    for (int word : cuts)
        for (int j = 0; j < frame_count; ++j)
            totals[j] += distances[word][j];
    int least = *std::min_element(totals.begin(), totals.end());
    assert(4 * least >= 11 * int(cuts.size()));
    attained |= 4 * least == 11 * int(cuts.size());
}

int lift(int syndrome) {
    int word = 0, bit = 0;
    for (int v = 1; v <= 15; ++v)
        if (v & (v - 1)) {
            if ((syndrome >> bit) & 1)
                word |= 1 << (v-1);
            ++bit;
        }
    return word;
}

void check_orbit(const std::vector<int>& quotient) {
    std::vector<int> directions{simplex[1], simplex[2], simplex[4], simplex[8]};
    for (int syndrome : quotient)
        directions.push_back(lift(syndrome));
    auto preimage = span(directions);
    std::array<std::vector<int>, 15> incident;
    for (int i = 0; i < int(preimage.size()); ++i)
        for (int pos = 0; pos < 15; ++pos)
            if ((preimage[i] >> pos) & 1)
                incident[pos].push_back(i);

    std::set<Basis> checked;
    // Every physical vertex contributes its incident-position mask. Enumerate
    // multisets covering every position twice, allowing identical vertex masks.
    auto visit = [&](auto&& self, int needs_two, int unfilled,
                     const Basis& basis, int first) -> void {
        if (!unfilled) {
            Basis total = basis;
            for (int r : {1,2,4,8})
                insert(total, simplex[r]);
            int rank = std::count_if(total.begin(), total.end(), [](int x){ return x != 0; });
            if (rank != int(directions.size()))
                return;
            ++covers;
            if (checked.insert(basis).second) {
                ++cut_spaces;
                check_cut_space(basis);
            }
            return;
        }
        int pos = __builtin_ctz(unfilled);
        for (int i : incident[pos]) {
            int word = preimage[i];
            if (i < first || (word & ~unfilled))
                continue;
            int remaining = unfilled & ~(word & ~needs_two);
            Basis enlarged = basis;
            insert(enlarged, word);
            // At the same pivot, take the first and second masks in order.
            int lower = ((remaining >> pos) & 1) ? i : 0;
            self(self, needs_two & ~word, remaining, enlarged, lower);
        }
    };
    visit(visit, full, full, Basis{}, 0);
}

int main() {
    initialize_distances();
    std::string line;
    int count = 0;
    while (std::getline(std::cin, line)) {
        std::istringstream input(line);
        int rank, total, syndrome;
        input >> rank >> total;
        std::vector<int> quotient;
        while (input >> syndrome)
            quotient.push_back(syndrome);
        assert(rank == int(quotient.size()) && rank <= 5);
        check_orbit(quotient);
        ++count;
    }
    assert(count == 212 && covers == 11361949 && cut_spaces == 655381 && attained);
    std::cout << count << " quotient orbits, " << covers << " physical covers, "
              << cut_spaces << " cut spaces tested against all 168 frames.\n"
              << "Minimum restricted mean distance is 11/4.\n";
}
