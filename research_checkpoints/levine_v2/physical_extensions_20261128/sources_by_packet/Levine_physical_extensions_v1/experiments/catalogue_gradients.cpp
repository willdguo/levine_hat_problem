// Screen quotient ranks six through eight at the strict raw cutoff 323/100.
// Each rejection is a necessary cut-space bound, a graphic-minor obstruction,
// or the signed gradient relaxation described in the companion proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
// Screen complete cut spaces through their annihilators in the quotient preimage.

struct Price {
    int total;
    std::array<int, 15> extra;
};

using SmallSpace = std::pair<int, std::vector<int>>;

static std::array<int, 16> simplex{};
static std::array<int, 2048> lifts{};
static std::array<Price, 32768> functions{};
static std::vector<SmallSpace> normal_spaces;

constexpr int price_count=210;
constexpr int max_price=12;
static std::array<std::array<uint8_t,price_count+max_price>,32768> extra_functions{};
namespace r37_partition {

// Every row in a systematic basis has its own unit-column pivot. Three axes
// exhibit all seven nonzero F2^3 column patterns iff their four regions of
// size at least two in {A,B,C} are nonempty.
inline bool fano_on_systematic_axes(const std::array<int, 15>& axes, int rank) {
    for (int i = 2; i < rank; ++i)
        for (int j = 1; j < i; ++j) {
            const int A = axes[i], B = axes[j], AB = A & B;
            if (!(AB & (AB - 1))) continue;
            const int Ab = A & ~B, aB = B & ~A;
            for (int k = 0; k < j; ++k) {
                const int C = axes[k];
                if ((AB & C) && (AB & ~C) && (Ab & C) && (aB & C)) return true;
            }
        }
    return false;
}

inline bool fano_for_pivot_order(std::array<int, 15> rows, int rank, int n, bool reverse) {
    std::array<int, 15> pivots{};
    int pivot_mask = 0, count = 0;
    for (int q = 0; q < n && count < rank; ++q) {
        const int p = reverse ? n - 1 - q : q, bit = 1 << p;
        int i = count;
        while (i < rank && !(rows[i] & bit)) ++i;
        if (i == rank) continue;
        std::swap(rows[count], rows[i]);
        for (int j = 0; j < rank; ++j)
            if (j != count && (rows[j] & bit)) rows[j] ^= rows[count];
        pivots[count++] = bit;
        pivot_mask |= bit;
    }
    assert(count == rank);
    if (fano_on_systematic_axes(rows, rank)) return true;
    std::array<int, 15> dual{};
    int dual_rank = 0;
    for (int bits = ((1 << n) - 1) ^ pivot_mask; bits; bits &= bits - 1) {
        const int bit = bits & -bits;
        int d = bit;
        for (int i = 0; i < rank; ++i) if (rows[i] & bit) d |= pivots[i];
        dual[dual_rank++] = d;
    }
    return fano_on_systematic_axes(dual, dual_rank);
}

// rows[0..rank) must be independent binary words of length n <= 15.
// A true return is a rigorous obstruction to a physical graph realization.
inline bool fixed_basis_fano(const std::array<int, 15>& rows, int rank, int n = 15) {
    return fano_for_pivot_order(rows, rank, n, false) ||
           fano_for_pivot_order(rows, rank, n, true);
}

} // namespace r37_partition

inline bool r37_fano_reject(const int* independent_rows, int rank) {
    std::array<int, 15> rows{};
    std::copy_n(independent_rows, rank, rows.begin());
    return r37_partition::fixed_basis_fano(rows, rank);
}


void initialize() {
    std::vector<int> nonbasis;
    for (int v=1; v<16; ++v) {
        for (int a=1; a<16; ++a)
            simplex[a] |= __builtin_parity(a & v) << (v-1);
        if (v & (v-1)) nonbasis.push_back(v);
    }
    for (int s=0; s<2048; ++s)
        for (int j=0; j<11; ++j)
            if ((s >> j) & 1) lifts[s] |= 1 << (nonbasis[j]-1);
    for (int word=0; word<32768; ++word) {
        int best=-1, occupied=0;
        for (int a=1; a<16; ++a) {
            const int cut=word & simplex[a];
            const int size=__builtin_popcount(cut);
            if (size > best) { best=size; occupied=cut; }
            else if (size == best) occupied |= cut;
        }
        functions[word].total=best;
        for (int i=0; i<15; ++i) functions[word].extra[i]=(occupied >> i)&1;
        int cut_index=0;
        for (int a=1; a<16; ++a) for (int b=1; b<a; ++b) {
            int first=0, second=0;
            const int masks=(1<<(a-1)) | (1<<(b-1));
            for (int u=1; u<16; ++u) {
                int active=word&simplex[u];
                first=std::max(first,__builtin_popcount(active&simplex[a])
                                   +__builtin_popcount(active&simplex[b]));
                second=std::max(second,__builtin_popcount(active)
                                +__builtin_popcount(active & masks)
                                -((active>>((a^b)-1))&1));
            }
            extra_functions[word][cut_index]=first;
            extra_functions[word][cut_index+105]=second;
            ++cut_index;
        }
        int weight=__builtin_popcount(word);
        for (int t=1; t<=max_price; ++t)
            extra_functions[word][price_count+t-1]=word==0 ? 0 : std::max(0,t-weight);
    }
    std::set<int> visited{1};
    normal_spaces.push_back({1,{}});
    for (std::size_t i=0; i<normal_spaces.size(); ++i) {
        auto [members, basis] = normal_spaces[i];
        for (int a=1; a<16; ++a) {
            if (members & (1<<a)) continue;
            int extended=members;
            for (int b=0; b<16; ++b)
                if (members & (1<<b)) extended |= 1<<(a^b);
            if (visited.insert(extended).second) {
                auto next=basis;
                next.push_back(a);
                normal_spaces.push_back({extended,next});
            }
        }
    }
    assert(normal_spaces.size() == 67);
}

struct FourMinor {
    std::array<bool,32768> graphic{};
    int count=0;
    FourMinor(){
        for(int a=1;a<16;++a)for(int b=1;b<16;++b)if(b!=a)
        for(int c=1;c<16;++c)if(c!=a&&c!=b&&c!=(a^b))
        for(int d=1;d<16;++d){
            std::array<int,8> span{0,a,b,a^b,c,a^c,b^c,a^b^c};
            if(std::find(span.begin(),span.end(),d)!=span.end())continue;
            int maxmask=0;
            for(int x:{a,b,c,d,a^b,a^c,a^d,b^c,b^d,c^d})maxmask|=1<<(x-1);
            if(graphic[maxmask])continue;
            ++count;
            for(int m=maxmask;;m=(m-1)&maxmask) {graphic[m]=true;if(!m)break;}
        }
        assert(count==168);
    }
    bool excludes(std::array<int,15> rows,int rank,const std::array<int,15>& order)const{
        int used=0;
        for(int j:order){
            int i=used;while(i<rank&&!(rows[i]&(1<<j)))++i;
            if(i==rank)continue;
            std::swap(rows[used],rows[i]);
            for(int k=0;k<rank;++k)if(k!=used&&(rows[k]&(1<<j)))rows[k]^=rows[used];
            if(++used==rank)break;
        }
        assert(used==rank);
        for(int i=3;i<rank;++i)for(int j=2;j<i;++j)
        for(int k=1;k<j;++k)for(int l=0;l<k;++l){
            std::array<int,16> cells{};
            cells[0]=32767;
            int len=1;
            for(int ax:{rows[i],rows[j],rows[k],rows[l]}){
                for(int u=0;u<len;++u){cells[u+len]=cells[u]&ax;cells[u]&=~ax;}
                len*=2;
            }
            int mask=0;
            for(int pat=1;pat<16;++pat)if(cells[pat])mask|=1<<(pat-1);
            if(!graphic[mask])return true;
        }
        return false;
    }
};

FourMinor four;
std::array<int,15> direct,reverse;
using Mask = int;
int weight(Mask w) { return __builtin_popcount(static_cast<unsigned>(w)); }
int first(Mask w) { return __builtin_ctz(static_cast<unsigned>(w)); }

struct Basis {
    std::array<Mask, 15> pivot{};
    int rank = 0;

    bool add(Mask w) {
        for (int j = 14; j >= 0 && w; --j) {
            if (!(w & (1 << j))) continue;
            if (pivot[j]) w ^= pivot[j];
            else { pivot[j] = w; ++rank; return true; }
        }
        return false;
    }

    std::vector<Mask> words() const {
        std::vector<Mask> result{0};
        result.reserve(1 << rank);
        for (Mask v : pivot) {
            if (!v) continue;
            const int length = static_cast<int>(result.size());
            for (int i = 0; i < length; ++i) result.push_back(result[i] ^ v);
        }
        return result;
    }
};

struct Components {
    std::array<int, 15> parent{};
    Components() { std::iota(parent.begin(), parent.end(), 0); }
    int find(int x) { return x == parent[x] ? x : parent[x] = find(parent[x]); }
    void join(int a, int b) { parent[find(a)] = find(b); }
};

struct Walsh {
    std::array<Mask, 16> character{};
    std::array<int, 32768> syndrome{};
    std::array<Mask, 1024> representative{};
    std::unordered_map<Mask, std::array<uint8_t, 1024>> tables;

    Walsh() {
        for (int r = 0; r < 16; ++r)
            for (int v = 1; v < 16; ++v)
                if (weight(v & r) & 1) character[r] |= 1 << (v - 1);
        Basis equivalence;
        for (Mask w : {character[1], character[2], character[4], character[8], 32767})
            equivalence.add(w);
        for (Mask w = 0; w < 32768; ++w) {
            Mask reduced = w;
            int index = 0, k = 0;
            for (int j = 14; j >= 0; --j) {
                if (equivalence.pivot[j]) {
                    if (reduced & (1 << j)) reduced ^= equivalence.pivot[j];
                } else {
                    index |= ((reduced >> j) & 1) << k++;
                }
            }
            syndrome[w] = index;
            representative[index] = reduced;
        }
    }

    const std::array<uint8_t, 1024>& distances(Mask cut) {
        auto [it, fresh] = tables.try_emplace(cut);
        if (!fresh) return it->second;
        auto& range = it->second;
        for (int o = 0; o < 1024; ++o) {
            int lo = 16, hi = 0;
            for (Mask w : character) {
                int d = weight(cut & (representative[o] ^ w));
                lo = std::min(lo, d);
                hi = std::max(hi, d);
            }
            range[o] = static_cast<uint8_t>(hi - lo);
        }
        return range;
    }

};

struct CutBounds {
    int best = 0;
    std::array<uint16_t,1024> canonical{};
    CutBounds(Mask cut, Walsh& walsh) {
        for (Mask h : walsh.character) best = std::max(best, weight(h & cut));
        Basis outside;
        for (Mask m = 32767 ^ cut; m; m &= m - 1)
            outside.add(walsh.syndrome[m & -m]);
        for (int o = 0; o < 1024; ++o) {
            int reduced = o;
            for (int k = 9; k >= 0; --k)
                if (outside.pivot[k] && ((reduced >> k) & 1)) reduced ^= outside.pivot[k];
            canonical[o] = reduced;
        }
    }
};

struct BoundsCache {
    Walsh walsh;
    std::unordered_map<int,CutBounds> information;
    const CutBounds& info(Mask cut) {
        auto [it,inserted] = information.try_emplace(cut,cut,walsh);
        return it->second;
    }
};

struct UniversalGradient {
    int rank;
    std::array<int,15> rows{}, pivot{}, support{}, negative{}, adjacency{}, tree{};
    std::vector<int> nonpivots;
    std::vector<int> cut_words, basis_words, orientations;
    BoundsCache& cache;
    int remaining = 0, processed = 0, needed = 0;


    UniversalGradient(const std::vector<int>& basis, BoundsCache& c)
        : rank(static_cast<int>(basis.size())), cache(c) {
        std::copy(basis.begin(), basis.end(), rows.begin());
        int used = 0, pivmask = 0;
        for (int j = 0; j < 15 && used < rank; ++j) {
            int i = used;
            while (i < rank && !(rows[i] & (1 << j))) ++i;
            if (i == rank) continue;
            std::swap(rows[i], rows[used]);
            for (int k = 0; k < rank; ++k)
                if (k != used && (rows[k] & (1 << j))) rows[k] ^= rows[used];
            pivot[used++] = j;
            pivmask |= 1 << j;
        }
        if (used != rank) throw std::logic_error("dependent input basis");
        for (int i = 0; i < rank; ++i) support[pivot[i]] = 1 << i;
        Components components;
        for (int j = 0; j < 15; ++j) if (!(pivmask & (1 << j))) {
            nonpivots.push_back(j);
            for (int i = 0; i < rank; ++i) if (rows[i] & (1 << j)) {
                int p = pivot[i];
                support[j] |= 1 << i;
                adjacency[p] |= 1 << j;
                adjacency[j] |= 1 << p;
                if (components.find(j) != components.find(p)) {
                    components.join(j,p);
                    tree[j] |= 1 << p;
                    tree[p] |= 1 << j;
                }
            }
        }
        for (int j : nonpivots) {
            if (!support[j]) throw std::logic_error("zero physical edge");
            for (int i = 0; i < rank; ++i)
                if ((support[j] & (1 << i)) && !(tree[j] & (1 << pivot[i]))) {
                    std::vector<int> cycle;
                    bool path = tree_path(j,-1,pivot[i],cycle);
                    if (!path) throw std::logic_error("missing spanning tree path");
                    if (cycle_parity(cycle)) negative[j] |= 1 << i;
                }
        }
        // Flipping a complete matroid block preserves the entire real
        // gradient subspace. The lift relaxation is invariant under every
        // such reorientation, including a separate flip at each coloop.
        std::array<int,15> block_words{};
        for (int j = 0; j < 15; ++j) block_words[components.find(j)] |= 1 << j;
        Basis orientation_reductions;
        for (int block : block_words) if (block)
            orientation_reductions.add(cache.walsh.syndrome[block]);
        int pivot_constraints = 0;
        for (int j = 0; j < 10; ++j) if (orientation_reductions.pivot[j])
            pivot_constraints |= 1 << j;
        for (int o = 0; o < 1024; ++o)
            if (!(o & pivot_constraints)) orientations.push_back(o);
        int size = 1 << rank;
        cut_words.resize(size);
        basis_words.resize(size);
        for (int m = 1; m < size; ++m) {
            int i = first(m);
            cut_words[m] = cut_words[m & (m-1)] ^ rows[i];
            basis_words[m] = basis_words[m & (m-1)] | (1 << pivot[i]);
        }
        evaluate();
    }

    bool tree_path(int at, int previous, int target, std::vector<int>& nodes) {
        nodes.push_back(at);
        if (at == target) return true;
        for (int m = tree[at]; m; m &= m - 1) {
            int v = first(m);
            if (v != previous && tree_path(v,at,target,nodes)) return true;
        }
        nodes.pop_back();
        return false;
    }

    // Fundamental determinant on an induced 2k-cycle has two monomials
    // with opposite total signs, forcing product (-1)^k. When a chord
    // splits the cycle, its sign is counted twice and drops out.
    bool cycle_parity(const std::vector<int>& nodes) {
        int n = static_cast<int>(nodes.size());
        if (n < 4 || n % 2) throw std::logic_error("bad support cycle length");
        for (int i = 0; i < n; ++i)
            for (int j = i+2; j < n; ++j) {
                if (j-i == n-1 || !(adjacency[nodes[i]] & (1 << nodes[j]))) continue;
                std::vector<int> left(nodes.begin()+i,nodes.begin()+j+1);
                std::vector<int> right(nodes.begin()+j,nodes.end());
                right.insert(right.end(),nodes.begin(),nodes.begin()+i+1);
                return cycle_parity(left) ^ cycle_parity(right);
            }
        return (n/2) & 1;
    }

    void evaluate() {
        const int size = 1 << rank;
        int total_best = 0;
        for (int cut : cut_words) total_best += cache.info(cut).best;
        needed = total_best - (1938*size)/320;
        if (needed <= 0) return;
        std::array<int,1024> loss{};
        std::vector<std::vector<int>> stored;
        stored.resize(size);
        std::vector<int> alive = orientations;
        std::vector<int> order(size);
        for (int m = 0; m < size; ++m) {
            int cut = cut_words[m];
            int score = 8*cache.info(cut).best - weight(cut) - weight(m);
            order[m] = (96-score)*size + m;
        }
        std::sort(order.begin(),order.end());
        std::array<int,1024> seen{};
        seen.fill(-1);
        for (int item : order) {
            int m = item & (size-1);
            ++processed;
            const int cut = cut_words[m];
            const auto& info = cache.info(cut);
            const auto& values = cache.walsh.distances(cut);
            std::vector<int> keys;
            std::array<int,15> active{},threshold{};
            for (int j:nonpivots) {
                active[j] = m & support[j];
                threshold[j] = weight(active[j]);
            }
            const int movable = m & (m-1);
            for (int signs=movable;;signs=(signs-1)&movable) {
                int neg = basis_words[signs];
                bool valid = true;
                for (int j : nonpivots) {
                    int d = threshold[j] - 2*weight((signs^negative[j]) & active[j]);
                    if (d > 1 || d < -1) { valid = false; break; }
                    if (d < 0) neg |= 1 << j;
                }
                if (valid) {
                    int key = info.canonical[cache.walsh.syndrome[neg]];
                    if (seen[key] != m) { seen[key] = m; keys.push_back(key); }
                }
                if (signs == 0) break;
            }
            if (keys.empty()) { remaining = 0; return; } // Impossible for an actual graph.
            stored[m] = keys;
            int keep = 0;
            for (int o : alive) {
                int upper = 0;
                for (int key : keys) {
                    upper = std::max(upper,int(values[o^key]));
                    if (upper == info.best) break;
                }
                loss[o] += info.best - upper;
                if (loss[o] < needed) alive[keep++] = o;
            }
            alive.resize(keep);
            if (alive.empty()) return;
        }
        {
            std::vector<int> failed;
            for (int o : alive) {
                bool certified = false;
                for (int s = 1; s < 16 && !certified; ++s) {
                    int total = 0;
                    for (int m=0;m<size;++m) {
                        int sliced = cut_words[m] & cache.walsh.character[s];
                        const auto& ranges = cache.walsh.distances(sliced);
                        int maximum = 0;
                        for (int key : stored[m]) maximum=std::max(maximum,int(ranges[o^key]));
                        total += maximum;
                    }
                    certified = 200*total<=646*size;
                }
                if (!certified) failed.push_back(o);
            }
            alive = std::move(failed);
        }
        remaining = (1024/static_cast<int>(orientations.size()))*static_cast<int>(std::count_if(alive.begin(),alive.end(),[&](int o){return loss[o]<needed;}));
    }
};


BoundsCache gradient_cache;
long long total_tested = 0;
struct Orbit {
    int id, rank, total_weight, dim, size;
    std::vector<int> basis;
    std::vector<Price> fourier;
    std::vector<char> forbid;
    std::vector<int> coord_words;
    int full_index=-1;
    std::vector<std::array<int32_t,price_count+max_price>> transforms;
    std::vector<int> priority;
    std::array<int,16> corrections{};
    long long considered=0, uniform_survivors=0, doubled_survivors=0, final_survivors=0;
    long long after_minors=0;
    int skipped_normals=0;

    Orbit(int i, int r, int w, std::vector<int> b)
        : id(i), rank(r), total_weight(w), dim(r+4), size(1<<dim), basis(b),
          fourier(size), forbid(size), coord_words(size) {
        std::vector<int> columns{simplex[1],simplex[2],simplex[4],simplex[8]};
        for (int v : basis) columns.push_back(lifts[v]);
        for (int j=0; j<15; ++j) {
            int coord=0;
            for (int i=0; i<dim; ++i) coord|=((columns[i] >> j)&1)<<i;
            forbid[coord]=true;
        }
        for (int x=0; x<size; ++x) {
            if (x) coord_words[x]=coord_words[x&(x-1)]^columns[__builtin_ctz(x)];
            if (coord_words[x] == 32767) full_index=x;
            fourier[x]=functions[coord_words[x]];
        }
        for (int step=1; step<size; step*=2) {
            for (int lo=0; lo<size; lo+=2*step) {
                for (int j=0; j<step; ++j) {
                    auto& a=fourier[lo+j]; auto& b=fourier[lo+j+step];
                    int u=a.total, v=b.total;
                    a.total=u+v; b.total=u-v;
                    for (int z=0; z<15; ++z) {
                        u=a.extra[z]; v=b.extra[z];
                        a.extra[z]=u+v; b.extra[z]=u-v;
                    }
                }
            }
        }
    }

    void prepare_transforms() {
        if (!transforms.empty()) return;
        transforms.resize(size);
        for (int x=0; x<size; ++x)
            std::copy(extra_functions[coord_words[x]].begin(),extra_functions[coord_words[x]].end(),
                      transforms[x].begin());
        for (int step=1; step<size; step*=2)
            for (int base=0; base<size; base+=2*step)
                for (int j=0; j<step; ++j) {
                    auto& left=transforms[base+j];
                    auto& right=transforms[base+j+step];
                    for (int k=0; k<price_count+max_price; ++k) {
                        int a=left[k], b=right[k];
                        left[k]=a+b; right[k]=a-b;
                    }
                }
        for (int k=9; k>=3; --k) priority.push_back(price_count+k-1);
        for (int k=105; k<price_count; ++k) priority.push_back(k);
        for (int k=0; k<105; ++k) priority.push_back(k);
    }

    void inspect(const std::array<int,16>& terms, int count, int total) {
        ++considered;
        if (320*total <= 1938*size) return;
        ++uniform_survivors;
        for (int z=0; z<15; ++z) {
            int extra=0;
            for (int j=0; j<count; ++j) extra+=fourier[terms[j]].extra[z];
            if (100*(total+extra)<=646*size) return;
        }
        ++doubled_survivors;
        if (full_index!=-1) {
            bool bipartite=true;
            for (int k=1; k<count; k*=2) bipartite &= !__builtin_parity(full_index&terms[k]);
            if (bipartite) return;
        }
        prepare_transforms();
        int physical_rank=dim-__builtin_ctz(count);
        for (int i=0; i<int(priority.size()); ++i) {
            const int price=priority[i];
            int sum=0;
            for (int j=0; j<count; ++j) sum+=transforms[terms[j]][price];
            bool passes=(price<price_count) ? 100*sum <= 646*size
                : sum < count*((physical_rank+1)*(price-price_count+1)-30);
            if (passes) {
                if (i>0) std::swap(priority[i],priority[i/2]);
                return;
            }
        }
        ++final_survivors;
        std::array<int,15> rows{};
        int length=0;
        for (int j=0; j<dim; ++j) {
            int key=0;
            for (int k=1; k<count; k*=2) {
                if ((terms[k] >> j)&1) key|=k;
            }
            const int point=(1<<j)^corrections[key];
            if (point) rows[length++]=coord_words[point];
        }
        assert(length==physical_rank);
if (r37_fano_reject(rows.data(),length)) return;
        if (four.excludes(rows,length,direct) || four.excludes(rows,length,reverse)) return;
        ++after_minors;
        ++total_tested;
        std::vector<int> basis_words(rows.begin(), rows.begin() + length);
        UniversalGradient gradient(basis_words, gradient_cache);
        if (gradient.remaining) {
            std::cout << "C " << id << ' ' << gradient.remaining;
            for (int word : basis_words) std::cout << ' ' << word;
            std::cout << '\n';
        }
    }

    void extend(const std::vector<int>& normals, int depth,
                std::array<int,16>& terms, int count, int total) {
        if (depth == int(normals.size())) { inspect(terms, count, total); return; }
        for (int feature=normals[depth]; feature<size; feature+=16) {
            int new_total=total;
            bool allowed=true;
            for (int j=0; j<count; ++j) {
                int member=terms[j]^feature;
                if (forbid[member]) { allowed=false; break; }
                terms[count+j]=member;
                new_total+=fourier[member].total;
            }
            if (allowed) extend(normals, depth+1, terms, 2*count, new_total);
        }
    }

    void run() {
        for (int n = 1; n < 16; ++n) {
            const int plane = 32767 ^ simplex[n];
            if (std::all_of(coord_words.begin(), coord_words.end(), [&](int word) {
                    return __builtin_popcount(word & plane) % 4 == 0;
                })) return;
        }
        for (const auto& entry:normal_spaces) {
            const auto& normals=entry.second;
            int intersection_rank=4-int(normals.size());
            int m=rank+intersection_rank;
            int extra_cost=8+(m>=2 ? std::max(0,8*(m+1)-60) : 0);
            if (160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)) {
                ++skipped_normals;
                continue;
            }
            corrections.fill(-1);
            for (int x=0; x<16; ++x) {
                int key=0;
                for (std::size_t k=0; k<normals.size(); ++k)
                    key|=__builtin_parity(x&normals[k])<<k;
                if (corrections[key]<0) corrections[key]=x;
            }
            std::array<int,16> terms{};
            extend(normals,0,terms,1,fourier[0].total);
        }
    }
};

int main(int argc, char** argv) {
    if (argc != 2 && argc != 4) return 2;
    std::ifstream input(argv[1]);
    if (!input) return 2;
    int lo = argc == 4 ? std::stoi(argv[2]) : 0;
    int hi = argc == 4 ? std::stoi(argv[3]) : std::numeric_limits<int>::max();
    initialize();
    std::iota(direct.begin(), direct.end(), 0);
    reverse = direct;
    std::reverse(reverse.begin(), reverse.end());
    int id = 0;
    std::string line;
    while (std::getline(input, line)) {
        int index = id++;
        std::istringstream row(line);
        int rank, leader;
        row >> rank >> leader;
        if (index < lo || index > hi || rank < 6 || rank > 8) continue;
        bool possible = false;
        for (int m = rank; m <= rank + 4; ++m) {
            int lower = (leader << (m - rank)) + 8 + std::max(0, 8*(m + 1) - 60);
            if (160 * lower < 542 * (1 << m)) possible = true;
        }
        if (!possible) continue;
        std::vector<int> generators;
        for (int v; row >> v;) generators.push_back(v);
        assert(static_cast<int>(generators.size()) == rank);
        Orbit{index, rank, leader, generators}.run();
    }
    std::cout << total_tested << " post-minor cut spaces\n";
    if (argc == 2 && (id != 10445 || total_tested != 7216891)) return 1;
    return 0;
}
