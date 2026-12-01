// Exact flag-only upper functional for all three-label target maps.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>

struct Policy {
    std::array<int,8> target{};
    // mass[i][j] = probability of target i and observed flag j, in units of 1/64.
    int mass[3][3]{};
};

int main() {
    const std::array<int,8> weight{1,3,3,9,3,9,9,27};
    std::vector<Policy> policies;
    for (int code=0; code<2187; ++code) {
        int rest=code;
        Policy f;
        for (int state=1; state<8; ++state) {
            int i=rest%3;
            rest/=3;
            f.target[state]=i;
            for (int j=0; j<3; ++j)
                if (state & (1<<j)) f.mass[i][j]+=weight[state];
        }
        policies.push_back(f);
    }
    int best=0, ties=0;
    for (const auto& f: policies) for (const auto& g: policies) {
        int score=0;
        for (int i=0; i<3; ++i) for (int j=0; j<3; ++j)
            score+=4*f.mass[i][j]*g.mass[j][i];
        for (int state=1; state<8; ++state) {
            int first=0,second=0;
            for (int j=0; j<3; ++j) if (state & (1<<j)) {
                first=std::max(first,g.mass[j][f.target[state]]);
                second=std::max(second,f.mass[j][g.target[state]]);
            }
            score+=weight[state]*(first+second);
        }
        if (score>best) { best=score; ties=0; }
        if (score==best) ++ties;
    }
    std::cout << policies.size()*policies.size() << " table pairs, maximum "
              << best << "/16384, " << ties << " maximizing pairs.\n";
    assert(10*best<=9*16384);
}
