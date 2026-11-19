// Verify the four-color rainbow-line certificate on the 15 nonzero
// binary four-vectors. Compile using c++ -O3 -std=c++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>

namespace {
constexpr int size = 16;
std::array<int, size> color{};
std::array<int, 4> count{};
std::array<int, size> line_count{};
int prior_pair[size][7][2]{};
int best = 0;
std::uint64_t visits = 0;

void visit(int v, int used, int nonrainbow, int collisions) {
    if (v == size) {
        const int rainbow = 35 - nonrainbow;
        best = std::max(best, 7*rainbow + collisions);
        ++visits;
        return;
    }
    std::array<int, 4> new_nonrainbow{};
    for (int j = 0; j < line_count[v]; ++j) {
        const int a = color[prior_pair[v][j][0]];
        const int b = color[prior_pair[v][j][1]];
        if (a == b) {
            for (int &n : new_nonrainbow) ++n;
        } else {
            ++new_nonrainbow[a];
            ++new_nonrainbow[b];
        }
    }
    // Color names are introduced in first-appearance order.
    for (int c = 0; c < std::min(4, used+1); ++c) {
        color[v] = c;
        const int previous = count[c]++;
        visit(v+1, std::max(used, c+1), nonrainbow+new_nonrainbow[c], collisions+previous);
        --count[c];
    }
}
}

int main() {
    for (int v = 1; v < size; ++v) {
        for (int a = 1; a < v; ++a) {
            const int b = a ^ v;
            if (a < b && b < v) {
                const int j = line_count[v]++;
                prior_pair[v][j][0] = a;
                prior_pair[v][j][1] = b;
            }
        }
    }
    visit(1, 0, 0, 0);
    // Sum of the Stirling numbers of the second kind S(15,j), 1<=j<=4.
    assert(visits == 44747435 && best == 175);
    std::cout << "Verified 7*rainbow + collisions <= " << best
              << " on " << visits << " four-color partitions.\n";
}
