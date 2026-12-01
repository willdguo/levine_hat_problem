// Exact local bound for eight fixed physical arrows in the five-cycle chart.
// Build with c++ -std=c++17 -O2, with assertions enabled.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

static_assert(std::numeric_limits<int>::digits >= 31, "Use 32-bit int or wider.");
using Mask = int;
using WordList = std::array<Mask, 256>;
constexpr int slots = 8;
constexpr Mask full = 255;
constexpr int scale = 2048;  // Denominator for the signed averages actually visited.

std::array<int, 256> support_bound{};
std::array<std::array<std::uint8_t, 256>, 256> response{};
std::array<std::array<Mask, 256>, 8> translation{};
std::array<int, 9> spaces{}, full_support{}, support_max{}, residual{}, representatives{};
std::array<int, 9> graph_count{}, signed_max{};
std::array<long long, 9> priced{};

int count_bits(Mask x) {
    return static_cast<int>(std::bitset<slots>(static_cast<unsigned>(x)).count());
}

// A cut gives a support z. The negative entries of the eight-arrow word
// form z intersected with neg. The table is the unnormalized orbit objective.
void prepare() {
    int w[5][slots];
    for (int i = 0; i < 5; ++i)
        for (int t = 0; t < slots; ++t)
            w[i][t] = count_bits((i+1) & t) % 2 ? -1 : 1;

    std::vector<Mask> planes;
    for (int i = 0; i < 5; ++i) {
        for (int sign : {-1, 1}) {
            Mask plane = 0;
            for (int t = 0; t < slots; ++t)
                if (w[i][t] == sign * w[(i+1)%5][t]) plane |= 1 << t;
            planes.push_back(plane);
        }
    }
    std::sort(planes.begin(), planes.end());
    planes.erase(std::unique(planes.begin(), planes.end()), planes.end());
    assert((planes == std::vector<Mask>{15,85,102,105,150,153,170,240}));

    for (Mask z = 0; z <= full; ++z) {
        for (Mask plane : planes)
            support_bound[z] = std::max(support_bound[z], count_bits(z & plane));
        for (int shift = 0; shift < slots; ++shift)
            for (int t = 0; t < slots; ++t)
                if (z & (1 << t)) translation[shift][z] |= 1 << (t ^ shift);

        for (Mask neg = 0; neg <= full; ++neg) {
            std::array<int, 5> f{};
            for (int i = 0; i < 5; ++i)
                for (int t = 0; t < slots; ++t)
                    if (z & (1 << t)) f[i] += (neg & (1 << t)) ? -w[i][t] : w[i][t];
            int twice = 0;
            for (int i = 0; i < 5; ++i)
                twice = std::max(twice, std::abs(f[i]) + std::abs(f[(i+1)%5]));
            assert(twice % 2 == 0 && twice / 2 <= support_bound[z]);
            response[z][neg] = static_cast<std::uint8_t>(twice / 2);
        }
    }
}

int rank_of(const std::vector<Mask>& stars) {
    std::array<Mask, slots> basis{};
    int rank = 0;
    for (Mask word : stars) {
        for (int pivot = slots-1; pivot >= 0; --pivot) {
            if ((word & (1 << pivot)) == 0) continue;
            if (basis[pivot]) {
                word ^= basis[pivot];
            } else {
                basis[pivot] = word;
                ++rank;
                break;
            }
        }
    }
    return rank;
}

bool least_translate(const WordList& words, int n) {
    WordList original = words;
    std::sort(original.begin(), original.begin()+n);
    for (int shift = 1; shift < slots; ++shift) {
        WordList other{};
        for (int j = 0; j < n; ++j) other[j] = translation[shift][words[j]];
        std::sort(other.begin(), other.begin()+n);
        if (std::lexicographical_compare(other.begin(), other.begin()+n,
                                         original.begin(), original.begin()+n))
            return false;
    }
    return true;
}

void evaluate(const std::vector<Mask>& stars, int rank) {
    if (rank_of(stars) != rank) return;  // Already classified under its actual span.
    ++graph_count[rank];
    std::array<int, slots> initial, terminal;
    initial.fill(-1);
    terminal.fill(-1);
    for (int v = 0; v < static_cast<int>(stars.size()); ++v) {
        for (int t = 0; t < slots; ++t) {
            if ((stars[v] & (1 << t)) == 0) continue;
            if (initial[t] < 0) initial[t] = v;
            else {
                assert(terminal[t] < 0);
                terminal[t] = v;
            }
        }
    }
    for (int t = 0; t < slots; ++t) assert(0 <= initial[t] && initial[t] < terminal[t]);

    // Reversing every arrow of one connected component preserves its joint law.
    Mask unseen = full, pinned = 0;
    while (unseen) {
        Mask bit = unseen & -unseen;
        Mask component = bit, old = 0;
        pinned |= bit;
        while (component != old) {
            old = component;
            for (Mask star : stars)
                if (component & star) component |= star;
        }
        unseen ^= component;
    }
    std::vector<Mask> orientations;
    for (Mask v = 0; v <= full; ++v)
        if ((v & pinned) == 0) orientations.push_back(v);

    // Reversing ALL physical signs negates the full arrow word and leaves
    // the objective unchanged. Fix the last physical sign to minus.
    int n = 1 << (stars.size()-1);
    assert(n <= scale && scale % n == 0);
    std::array<int, 256> sums{};
    for (Mask signs = 0; signs < n; ++signs) {
        Mask z = 0, neg = 0;
        for (int t = 0; t < slots; ++t) {
            int a = (signs >> initial[t]) & 1;
            int b = (signs >> terminal[t]) & 1;
            if (a != b) {
                z |= 1 << t;
                if (!a) neg |= 1 << t;
            }
        }
        for (Mask o : orientations) sums[o] += response[z][neg ^ o];
    }
    priced[rank] += static_cast<long long>(n) * orientations.size();
    for (Mask o : orientations) {
        assert(8 * sums[o] <= 25 * n);
        signed_max[rank] = std::max(signed_max[rank], sums[o] * (scale/n));
    }
}

void graph_realizations(const WordList& words, int rank) {
    std::array<std::vector<Mask>, slots> through;
    for (int j = 1; j < (1 << rank); ++j)
        for (int t = 0; t < slots; ++t)
            if (words[j] & (1 << t)) through[t].push_back(words[j]);
    for (auto& choices : through) std::sort(choices.begin(), choices.end());
    std::vector<Mask> stars;

    // 'once' means covered at least once, 'twice' exactly twice.
    auto visit = [&](auto&& self, Mask once, Mask twice, int previous_slot,
                     Mask previous_star) -> void {
        if (twice == full) {
            evaluate(stars, rank);
            return;
        }
        if (stars.size() >= static_cast<unsigned>(2*rank)) return;
        int t = 0;
        while (twice & (1 << t)) ++t;  // At least one slot is not saturated.
        for (Mask star : through[t]) {
            if (star & twice) continue;
            if (previous_slot == t && star < previous_star) continue;
            stars.push_back(star);
            self(self, once | star, twice | (once & star), t, star);
            stars.pop_back();
        }
    };
    visit(visit, 0, 0, -1, 0);
}

void classify(const WordList& words, int rank) {
    ++spaces[rank];
    int n = 1 << rank, sum = 0;
    Mask occupied = 0;
    for (int j = 0; j < n; ++j) {
        occupied |= words[j];
        sum += support_bound[words[j]];
    }
    if (occupied != full) return;
    ++full_support[rank];
    support_max[rank] = std::max(support_max[rank], sum);
    if (8 * sum <= 25 * n) return;
    ++residual[rank];
    if (!least_translate(words,n)) return;
    ++representatives[rank];
    graph_realizations(words, rank);
}

void all_cut_spaces() {
    for (Mask pivots = 1; pivots <= full; ++pivots) {
        std::vector<int> pivot;
        for (int t = 0; t < slots; ++t)
            if (pivots & (1 << t)) pivot.push_back(t);
        WordList words{};
        auto append = [&](auto&& self, int i) -> void {
            if (i == static_cast<int>(pivot.size())) {
                classify(words, i);
                return;
            }
            int t = pivot[i];
            Mask free = (full ^ pivots) & (256 - (2 << t)); // Nonpivots strictly right of t.
            for (Mask tail = free;; tail = (tail-1) & free) {
                Mask row = (1 << t) | tail;
                for (int j = 0; j < (1 << i); ++j) words[j+(1 << i)] = words[j] ^ row;
                self(self, i+1);
                if (!tail) break;
            }
        };
        append(append,0);
    }
}

void check_witness() {
    const std::array<int,8> a{0,2,3,1,0,4,1,4}, b{1,0,4,0,3,1,4,2};
    std::array<int,5> frequencies{};
    for (Mask signs=0; signs<32; ++signs) {
        Mask z=0,neg=0;
        for (int t=0;t<8;++t) {
            int x=(signs>>a[t])&1, y=(signs>>b[t])&1;
            if(x!=y){z|=1<<t;if(!x)neg|=1<<t;}
        }
        ++frequencies[response[z][neg]];
    }
    assert((frequencies==std::array<int,5>{2,0,6,8,16}));
}

int main() {
#ifdef NDEBUG
    std::cerr << "Run with assertions enabled.\n";
    return 2;
#endif
    prepare();
    all_cut_spaces();
    check_witness();
    assert((spaces == std::array<int,9>{0,255,10795,97155,200787,97155,10795,255,1}));
    assert((full_support == std::array<int,9>{0,1,1093,34041,122861,77527,9807,247,1}));
    assert((support_max == std::array<int,9>{0,4,12,28,54,104,204,396,768}));
    assert((residual == std::array<int,9>{0,0,0,281,1434,294,6,0,0}));
    assert((representatives == std::array<int,9>{0,0,0,50,206,47,3,0,0}));
    assert((graph_count == std::array<int,9>{0,0,0,88,1594,5637,15009,0,0}));
    assert((priced == std::array<long long,9>{0,0,0,90112,3264512,23089152,122953728,0,0}));
    assert((signed_max == std::array<int,9>{0,0,0,6144,6400,6400,6208,0,0}));
    std::cout << "rank residual translated representatives multigraphs evaluations signed-max/2048\n";
    for (int r=3; r<=6; ++r)
        std::cout << r << " " << residual[r] << " " << representatives[r] << " "
                  << graph_count[r] << " " << priced[r] << " " << signed_max[r] << "/2048\n";
    std::cout << "Every physical eight-arrow tuple has mean at most 25/8; "
                 "the five-sign witness attains 25/8.\n";
    return 0;
}
