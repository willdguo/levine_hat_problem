#include <algorithm>
#include <array>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>

using Space = std::vector<unsigned>;
using Visitor = std::function<void(const Space&)>;

// Split by intersection with the coordinate subspace whose last bit is zero.
// Extensions of W correspond bijectively to cosets of W in that subspace.
void subspaces(unsigned d, const Visitor& visit) {
    if (d == 0) {
        visit(Space{0});
        return;
    }
    unsigned bit = 1u << (d - 1);
    subspaces(d - 1, [&](const Space& W) {
        visit(W);
        std::array<bool, 256> used{};
        for (unsigned v = 0; v < bit; ++v) {
            if (used[v]) continue;
            Space extension = W;
            extension.reserve(2 * W.size());
            for (auto w : W) {
                used[v ^ w] = true;
                extension.push_back(bit | (v ^ w));
            }
            visit(extension);
        }
    });
}

int main() {
    std::array<std::array<unsigned, 256>, 2> score{};
    for (unsigned c : {0u, 1u}) {
        std::array<unsigned, 5> masks{};
        for (unsigned s : {0u, 1u}) for (unsigned t : {0u, 1u})
            for (unsigned z : {0u, 1u}) {
                unsigned marker = 1u << (4*s + 2*t + z);
                std::array<unsigned,5> marks{s^c, t^c, s^t^c, z, z^1u};
                for (unsigned j=0;j<marks.size();++j)
                    if (marks[j]) masks[j] |= marker;
            }
        for (unsigned x=0;x<256;++x)
            for (auto m : masks)
                score[c][x] = std::max(score[c][x], static_cast<unsigned>(__builtin_popcount(m & x)));
    }
    std::array<unsigned,9> counts{};
    std::array<std::array<unsigned,2>,9> maxima{};
    subspaces(8, [&](const Space& D) {
        unsigned r=0;
        while ((1u<<r)<D.size()) ++r;
        ++counts[r];
        for (unsigned c : {0u,1u}) {
            unsigned total=0;
            for (unsigned x : D) total+=score[c][x];
            maxima[r][c]=std::max(maxima[r][c], total);
        }
    });
    const std::array<unsigned,9> expectedCounts{1,255,10795,97155,200787,97155,10795,255,1};
    const std::array<unsigned,9> expectedEven{0,4,12,25,51,97,187,365,719};
    const std::array<unsigned,9> expectedOdd{0,4,12,25,50,96,187,365,719};
    for (unsigned r=0;r<9;++r) {
        std::cout<<r<<" "<<counts[r]<<" "<<maxima[r][0]<<" "<<maxima[r][1]<<" "<<(8u<<r)<<"\n";
        if (counts[r]!=expectedCounts[r] || maxima[r][0]!=expectedEven[r] || maxima[r][1]!=expectedOdd[r])
            return 1;
    }
}
