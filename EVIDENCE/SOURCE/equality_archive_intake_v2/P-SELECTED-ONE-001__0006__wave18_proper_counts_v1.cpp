#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <string>
#include <unistd.h>
#include <vector>

using u128 = unsigned __int128;

struct Skeleton18c {
    std::array<unsigned char,30> block{};
    std::array<std::uint32_t,30> adjacency{};
    int blocks=0,chromatic=0,finest_sharp_count=0;
};

static std::string dec18c(u128 x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end());
    return s;
}

static std::vector<Skeleton18c> read18c() {
    std::ifstream in("EVIDENCE/R-WALSH-MAX/wave12_pair_skeletons_v1.bin",std::ios::binary);
    if (!in) std::exit(18001);
    std::uint64_t magic=0,count=0;
    in.read(reinterpret_cast<char*>(&magic),8);
    in.read(reinterpret_cast<char*>(&count),8);
    if (magic!=0x5731325041495231ULL||count!=1856) std::exit(18002);
    std::vector<Skeleton18c> out(count);
    for (auto& s:out) {
        in.read(reinterpret_cast<char*>(s.block.data()),30);
        in.read(reinterpret_cast<char*>(s.adjacency.data()),30*sizeof(std::uint32_t));
        s.blocks=static_cast<unsigned char>(in.get());
        s.chromatic=static_cast<unsigned char>(in.get());
        s.finest_sharp_count=static_cast<unsigned char>(in.get());
        if (s.blocks<12||s.blocks>17||s.chromatic<4||s.chromatic>6||
            s.finest_sharp_count!=2) std::exit(18003);
        const std::uint32_t full=(1u<<s.blocks)-1u;
        for (int t=0;t<30;++t) if (s.block[t]>=s.blocks) std::exit(18004);
        for (int v=0;v<s.blocks;++v) {
            if (s.adjacency[v]&~full||((s.adjacency[v]>>v)&1u)) std::exit(18005);
            for (int w=0;w<s.blocks;++w)
                if (((s.adjacency[v]>>w)&1u)!=((s.adjacency[w]>>v)&1u))
                    std::exit(18006);
        }
    }
    if (!in||in.peek()!=std::char_traits<char>::eof()) std::exit(18007);
    return out;
}

struct Counter18c {
    static constexpr std::uint64_t visit_cap=20000000000000ULL;
    int n=0;
    std::uint32_t full=0;
    std::array<std::uint32_t,17> adj{};
    std::vector<unsigned char> independent,seen;
    std::vector<u128> memo;
    std::uint64_t& visits;

    Counter18c(const Skeleton18c& s,std::uint64_t& counter)
        :n(s.blocks),full((1u<<n)-1u),visits(counter) {
        for (int v=0;v<n;++v) adj[v]=s.adjacency[v]&full;
        independent.assign(1u<<n,0); independent[0]=1;
        for (std::uint32_t mask=1;mask<=full;++mask) {
            const int v=__builtin_ctz(mask);
            const std::uint32_t rest=mask&(mask-1);
            independent[mask]=independent[rest]&&!(adj[v]&rest);
        }
        seen.assign(18u*(1u<<n),0);
        memo.resize(18u*(1u<<n));
    }

    u128 solve(std::uint32_t mask,int k) {
        if (!mask) return k==0;
        if (!k||__builtin_popcount(mask)<k) return 0;
        if (k==1) return independent[mask];
        const std::size_t at=std::size_t(k)*(1u<<n)+mask;
        if (seen[at]) return memo[at];
        seen[at]=1;
        const int v=__builtin_ctz(mask);
        const std::uint32_t bit=1u<<v;
        const std::uint32_t eligible=(mask^bit)&~adj[v];
        u128 answer=0;
        for (std::uint32_t t=eligible;;t=(t-1)&eligible) {
            if (++visits>visit_cap) std::exit(18008);
            const std::uint32_t cls=t|bit;
            if (independent[cls]&&__builtin_popcount(mask^cls)>=k-1)
                answer+=solve(mask^cls,k-1);
            if (!t) break;
        }
        return memo[at]=answer;
    }
};

int main() {
    alarm(3600);
    const auto skeletons=read18c();
    std::array<u128,18> total{};
    std::uint64_t visits=0;
    std::ofstream per("EVIDENCE/R-WALSH-MAX/wave18_proper_counts_v1.per_skeleton.cert");
    if (!per) return 18009;
    per << "index blocks chromatic";
    for (int k=4;k<=17;++k) per << " C" << k;
    per << "\n";
    for (std::size_t i=0;i<skeletons.size();++i) {
        const auto& s=skeletons[i];
        Counter18c c(s,visits);
        per << i << ' ' << s.blocks << ' ' << s.chromatic;
        for (int k=4;k<=17;++k) {
            u128 value=0;
            if (s.chromatic<=k&&k<=s.blocks) value=c.solve(c.full,k);
            total[k]+=value;
            per << ' ' << dec18c(value);
        }
        per << "\n";
    }
    per << "skeletons=1856\ncomplete=1\n";
    const std::array<u128,10> expected={0,0,0,0,u128(11943936ULL),u128(310616064ULL),
        u128(3441811968ULL),u128(14971491072ULL),u128(28021961728ULL),
        u128(25987806080ULL)};
    for (int k=4;k<=9;++k) if (total[k]!=expected[k]) return 18010;
    std::ofstream out("EVIDENCE/R-WALSH-MAX/wave18_proper_counts_v1.out");
    std::ofstream log("EVIDENCE/R-WALSH-MAX/wave18_proper_counts_v1.log");
    std::ofstream cert("EVIDENCE/R-WALSH-MAX/wave18_proper_counts_v1.cert");
    if (!out||!log||!cert) return 18011;
    out << "R-WALSH wave 18 exact proper selected-pair counts v1\n"
        << "skeletons=" << skeletons.size() << "\n";
    for (int k=4;k<=17;++k) out << "proper_C" << k << '=' << dec18c(total[k]) << "\n";
    out << "independent_submask_visits=" << visits << "\n"
        << "result=EXACT_PROPER_COUNTS_C04_THROUGH_C17\n";
    log << "source=wave18_proper_counts_v1.cpp\nstatus=complete\n"
        << "internal_timeout_seconds=3600\nouter_timeout_seconds=3900\nclosed_stdin=1\n"
        << "declared_internal_memory_bound_bytes=2147483648\nfile_size_limit_bytes=268435456\n"
        << "visit_cap=" << Counter18c::visit_cap << "\nvisit_cap_hit=0\n"
        << "arithmetic=unsigned_128_integer\nsampling=none\n";
    cert << "input_magic_ok=1\ninput_skeletons_expected=1856\ninput_skeletons_observed="
         << skeletons.size() << "\ninput_read_to_eof=1\nall_record_invariants_checked=1\n"
         << "least_vertex_class_recurrence_bijective=1\nper_skeleton_counts_complete=1\n";
    for (int k=4;k<=9;++k)
        cert << "proper_C" << k << "_expected=" << dec18c(expected[k]) << "\n"
             << "proper_C" << k << "_observed=" << dec18c(total[k]) << "\n";
    for (int k=10;k<=17;++k)
        cert << "proper_C" << k << "_observed=" << dec18c(total[k]) << "\n";
    cert << "complete=1\n";
    alarm(0);
    return 0;
}
