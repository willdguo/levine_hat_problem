// Self-contained W3 exact extension certificate. No project/archive includes.
// Authoring this file does not authorize its compilation or mathematical execution.
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <exception>
#include <iostream>
#include <mutex>
#include <numeric>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

using U128 = unsigned __int128;
using Counts = std::array<U128,24>;
using Relation = std::array<int,30>;
using Clock = std::chrono::steady_clock;
static std::mutex output_mutex;
static void emit(const std::string& s) {
    std::lock_guard<std::mutex> lock(output_mutex);
    std::cout << s << '\n' << std::flush;
}
static std::string dec(U128 x) {
    if (!x) return "0";
    std::string s;
    while (x) { s.push_back(char('0'+x%10)); x/=10; }
    std::reverse(s.begin(),s.end()); return s;
}
template<class T, std::size_t N> static std::string nums(const std::array<T,N>& a) {
    std::string s="[";
    for (std::size_t i=0;i<N;++i) { if(i)s+=","; s+=std::to_string(a[i]); }
    return s+"]";
}
static std::string counts(const Counts& a) {
    std::string s="[";
    for (int i=0;i<24;++i) { if(i)s+=","; s+='"'+dec(a[i])+'"'; }
    return s+"]";
}
static void require(bool ok,const char* what) {
    if (!ok) throw std::runtime_error(what);
}
static int parity(unsigned a) { return __builtin_parity(a); }

struct Seed {
    std::string name;
    std::array<int,14> literal{};
    Relation canonical{};
    std::array<int,7> renaming{};
    int r=0, expected_loss=0;
};
static std::vector<Seed> seeds() {
    const std::array<std::string,9> names={"M1","M2","M3","M4","M5","M6","N3","N7","U"};
    const std::array<std::array<int,14>,9> pairs={{
        {{0,1,0,1,0,2,0,3,0,4,3,1,4,1}},
        {{0,1,0,1,0,2,0,3,1,3,4,3,2,3}},
        {{0,1,0,1,0,2,0,3,3,1,4,1,0,4}},
        {{0,1,0,1,2,3,0,2,1,2,1,3,4,2}},
        {{0,1,0,2,0,3,0,4,1,2,2,4,3,4}},
        {{0,1,0,2,1,2,0,3,1,3,2,4,0,4}},
        {{0,1,0,2,0,3,0,4,1,4,2,4,3,5}},
        {{0,1,0,2,3,5,0,4,1,4,2,4,0,3}},
        {{0,1,0,2,1,2,0,3,1,4,1,5,0,6}}
    }};
    std::vector<Seed> out;
    for(int i=0;i<9;++i) {
        Seed s;s.name=names[i];s.literal=pairs[i];
        s.canonical.fill(-1);s.renaming.fill(-1);
        for(int t=0;t<14;++t) {
            const int c=s.literal[t];
            if(s.renaming[c]<0)s.renaming[c]=s.r++;
            s.canonical[t]=s.renaming[c];
        }
        require(s.r==(i<6?5:(i<8?6:7)),"seed_class_count");
        for(int a=0;a<7;++a)require(s.canonical[2*a]!=s.canonical[2*a+1],"seed_separation");
        s.expected_loss=i<6?7:(i<8?14:30);out.push_back(s);
    }
    return out;
}

// With e_0=0, index m carries actual bits e_c=(m>>(c-1))&1, c>0.
// table[code] adds the loss at this assignment AND its global complement.
struct Geometry {
    std::array<std::uint32_t,16> power{}, row{};
    std::vector<unsigned char> table;
    std::uint64_t pair_sum=0,row_cases=0;
    Geometry() {
        power[0]=1;
        for(int i=1;i<=15;++i)power[i]=3*power[i-1];
        require(power[15]==14348907,"ternary_domain");
        for(int x=0;x<16;++x)for(int a=1;a<=15;++a)
            if(parity(a&x))row[x]|=1u<<(a-1);
    }
    void build() {
        table.resize(power[15]);
        for(std::uint32_t code=0;code<power[15];++code) {
            std::uint32_t copy=code,active=0,demand=0;
            for(int a=0;a<15;++a) {
                const unsigned d=copy%3;copy/=3;
                if(d)active|=1u<<a;
                if(d==2)demand|=1u<<a;
            }
            int lo=15,hi=0;
            for(int x=0;x<16;++x) {
                const int cost=__builtin_popcount(active&(row[x]^demand));
                lo=std::min(lo,cost);hi=std::max(hi,cost);
            }
            // Complement demand has cost |active|-cost at each identical row.
            const int both=lo+__builtin_popcount(active)-hi;
            require(0<=both&&both<=15,"table_byte_bound");
            table[code]=static_cast<unsigned char>(both);
            pair_sum+=both;row_cases+=16;
        }
        require(table[0]==0&&row_cases==229582512ULL,"all_sixteen_rows");
        emit("{\"event\":\"geometry\",\"patterns\":"+std::to_string(table.size())+
             ",\"row_cases\":"+std::to_string(row_cases)+",\"pair_sum\":"+std::to_string(pair_sum)+"}");
    }
};

using Completion=std::array<std::array<Counts,24>,9>;
static Completion completion() {
    Completion f{};
    for(int u=0;u<24;++u)f[0][u][u]=1;
    for(int m=1;m<=8;++m)for(int u=0;u<24;++u)for(int c=0;c<24;++c) {
        f[m][u][c]=U128(u)*U128(u?u-1:0)*f[m-1][u][c];
        if(u+1<24)f[m][u][c]+=U128(2*u)*f[m-1][u+1][c];
        if(u+2<24)f[m][u][c]+=f[m-1][u+2][c];
    }
    return f;
}

// Separate literal S-0001 score: all actual assignments, no table or complement pairing.
// mask selects frequencies; irrelevant class coordinates are deleted explicitly.
struct LiteralScore {std::uint64_t numerator=0;int classes=0;};
static LiteralScore literal_score(const Relation& rel,unsigned mask) {
    std::array<int,23> rename{};rename.fill(-1);
    std::array<std::array<int,16>,23> weight{};
    LiteralScore result;
    for(int a=1;a<=15;++a)if(mask&(1u<<(a-1)))for(int b=0;b<2;++b) {
        const int c=rel[2*(a-1)+b];require(c>=0&&c<23,"literal_class_index");
        if(rename[c]<0)rename[c]=result.classes++;
        for(int x=0;x<16;++x)weight[rename[c]][x]+=parity(a&x)^b;
    }
    std::array<int,16> score{};
    std::uint32_t previous=0;
    for(std::uint32_t i=0;i<(1u<<result.classes);++i) {
        const std::uint32_t gray=i^(i>>1);
        if(i) {
            const std::uint32_t changed=gray^previous;
            const int c=__builtin_ctz(changed),sign=(gray&changed)?1:-1;
            for(int x=0;x<16;++x)score[x]+=sign*weight[c][x];
        }
        result.numerator+=*std::max_element(score.begin(),score.end());previous=gray;
    }
    return result;
}

struct Limits {std::uint64_t nodes,lookups,updates;double seconds;};
struct Capped : std::exception {const char* reason;explicit Capped(const char* r):reason(r){};};
struct Search {
    const Seed& seed;const Geometry& g;const Completion& f;const Limits& limit;
    const int minimum_classes;
    Clock::time_point beginning;
    Relation rel;
    std::vector<std::uint32_t> pattern;
    Counts safe{},unsafe{};
    std::array<std::uint64_t,9> depth_nodes{},depth_safe{},depth_equal{};
    std::array<std::uint64_t,24> class_nodes{};
    std::uint64_t nodes=0,lookups=0,updates=0,max_states=0;
    int max_classes=0;
    bool have_residual=false;
    Relation residual{};
    int residual_classes=0;std::uint64_t residual_loss=0;
    Search(const Seed& s,const Geometry& gg,const Completion& ff,const Limits& ll,int minimum,Clock::time_point start):
        seed(s),g(gg),f(ff),limit(ll),minimum_classes(minimum),beginning(start),rel(s.canonical),pattern(1u<<22,0) {
        const LiteralScore lit=literal_score(rel,127);
        require(lit.classes==seed.r,"literal_seed_classes");
        const std::uint64_t seed_loss=(21ULL*(1u<<seed.r))/4-lit.numerator;
        require(seed_loss==std::uint64_t(seed.expected_loss),"literal_seed_loss");
        for(std::uint32_t state=0;state<(1u<<(seed.r-1));++state)
            for(int a=1;a<=7;++a) {
                const int u=bit(state,rel[2*(a-1)]),v=bit(state,rel[2*(a-1)+1]);
                if(u!=v)pattern[state]+=(1+u)*g.power[a-1];
            }
        emit("{\"event\":\"seed\",\"name\":\""+seed.name+"\",\"r\":"+std::to_string(seed.r)+
             ",\"literal\":"+nums(seed.literal)+",\"renaming\":"+nums(seed.renaming)+
             ",\"loss_sum\":"+std::to_string(seed_loss)+",\"score_sum\":"+std::to_string(lit.numerator)+"}");
    }
    static int bit(std::uint32_t m,int c) {return c?int((m>>(c-1))&1):0;}
    void reserve(std::uint64_t& counter,std::uint64_t amount,std::uint64_t cap,const char* why) {
        if(amount>cap-counter)throw Capped(why);counter+=amount;
    }
    std::uint64_t loss(int used) {
        const std::uint32_t n=1u<<(used-1);
        reserve(lookups,n,limit.lookups,"lookup_cap");
        std::uint64_t total=0;
        for(std::uint32_t m=0;m<n;++m)total+=g.table[pattern[m]];
        return total;
    }
    void expand(int used) {
        const std::uint32_t n=1u<<(used-1);
        reserve(updates,n,limit.updates,"update_cap");
        std::copy_n(pattern.begin(),n,pattern.begin()+n);
    }
    void change(int a,int used,int u,int v,int sign) {
        const std::uint32_t n=1u<<(used-1);
        reserve(updates,n,limit.updates,"update_cap");
        for(std::uint32_t m=0;m<n;++m) {
            const int eu=bit(m,u),ev=bit(m,v);
            const std::uint32_t term=(eu==ev?0:1+eu)*g.power[a-1];
            if(sign>0)pattern[m]+=term;else pattern[m]-=term;
        }
    }
    void visit(int j,int used) {
        // This is an empty-domain prune for the explicitly restricted C>=10 run.
        // It does not certify any descendant with fewer than ten classes.
        if(used+2*(8-j)<minimum_classes)return;
        if(nodes>=limit.nodes)throw Capped("node_cap");
        if((nodes&4095)==0&&std::chrono::duration<double>(Clock::now()-beginning).count()>limit.seconds)
            throw Capped("wall_clock_cap");
        const std::uint64_t value=loss(used);
        ++nodes;++depth_nodes[j];++class_nodes[used];
        max_classes=std::max(max_classes,used);max_states=std::max(max_states,std::uint64_t(1u<<(used-1)));
        if(j==0)require(value==std::uint64_t(seed.expected_loss),"table_literal_seed_agreement");
        if(16*value>=9ULL*(1ULL<<used)) {
            ++depth_safe[j];if(16*value==9ULL*(1ULL<<used))++depth_equal[j];
            for(int c=std::max(used,minimum_classes);c<=seed.r+16;++c)safe[c]+=f[8-j][used][c];
            return;
        }
        if(j==8) {
            ++unsafe[used];
            if(!have_residual||rel<residual) {
                have_residual=true;residual=rel;residual_classes=used;residual_loss=value;
            }
            return;
        }
        if((nodes&1048575)==0)emit("{\"event\":\"progress\",\"name\":\""+seed.name+
            "\",\"nodes\":"+std::to_string(nodes)+",\"lookups\":"+std::to_string(lookups)+"}");
        // Lexicographic token order. For each first endpoint, the next fresh label
        // available to the second endpoint depends on whether the first was born.
        const int a=8+j;
        for(int u=0;u<=used;++u) {
            const int middle=used+(u==used);
            for(int v=0;v<=middle;++v)if(v!=u) {
                const int next=middle+(v==middle);
                require(next<=seed.r+2*(j+1)&&next<=23,"class_domain");
                rel[2*(a-1)]=u;rel[2*(a-1)+1]=v;
                for(int born=used;born<next;++born)expand(born);
                change(a,next,u,v,1);visit(j+1,next);change(a,next,u,v,-1);
            }
        }
        rel[2*(a-1)]=rel[2*(a-1)+1]=-1;
    }
    void output(const std::string& status) {
        Counts pending{},target=f[8][seed.r];
        for(int c=0;c<minimum_classes;++c)target[c]=0;
        for(int c=0;c<24;++c) {
            require(safe[c]+unsafe[c]<=target[c],"partial_count_overflow");
            pending[c]=target[c]-safe[c]-unsafe[c];
            if(status=="complete")require(pending[c]==0,"complete_count_reconciliation");
        }
        emit("{\"event\":\"result\",\"name\":\""+seed.name+"\",\"status\":\""+status+
             "\",\"r\":"+std::to_string(seed.r)+",\"min_final_classes\":"+std::to_string(minimum_classes)+",\"nodes\":"+std::to_string(nodes)+
             ",\"lookups\":"+std::to_string(lookups)+",\"updates\":"+std::to_string(updates)+
             ",\"max_classes\":"+std::to_string(max_classes)+",\"max_pair_states\":"+std::to_string(max_states)+
             ",\"depth_nodes\":"+nums(depth_nodes)+",\"depth_safe\":"+nums(depth_safe)+
             ",\"depth_equal\":"+nums(depth_equal)+",\"class_nodes\":"+nums(class_nodes)+
             ",\"safe\":"+counts(safe)+",\"unsafe\":"+counts(unsafe)+
             ",\"pending\":"+counts(pending)+",\"total\":"+counts(target)+"}");
        if(have_residual) {
            const LiteralScore original=literal_score(residual,32767);
            require(original.classes==residual_classes,"residual_class_count");
            require(45ULL*(1ULL<<residual_classes)==4*(original.numerator+residual_loss),"residual_original_score");
            std::string locals="[";int sharp=0;
            for(int normal=1;normal<=15;++normal) {
                unsigned mask=0;
                for(int a=1;a<=15;++a)if(!parity(a&normal))mask|=1u<<(a-1);
                const LiteralScore local=literal_score(residual,mask);
                const bool is_sharp=16*local.numerator==81ULL*(1ULL<<local.classes);sharp+=is_sharp;
                if(normal>1)locals+=",";
                locals+="{\"normal\":"+std::to_string(normal)+",\"classes\":"+std::to_string(local.classes)+
                    ",\"score_sum\":"+std::to_string(local.numerator)+"}";
            }
            locals+="]";
            emit("{\"event\":\"residual\",\"name\":\""+seed.name+"\",\"scope\":\""+
                (status=="complete"?"smallest_in_seed":"smallest_observed_only")+"\",\"relation\":"+nums(residual)+
                ",\"classes\":"+std::to_string(residual_classes)+",\"loss_sum\":"+std::to_string(residual_loss)+
                ",\"score_sum\":"+std::to_string(original.numerator)+",\"sharp_count\":"+std::to_string(sharp)+
                ",\"locals\":"+locals+"}");
        } else emit("{\"event\":\"residual\",\"name\":\""+seed.name+"\",\"scope\":\""+
            (status=="complete"?"no_residual_terminal":"none_observed_in_incomplete_search")+"\"}");
    }
};

int main(int argc,char** argv) {
    try {
        require(argc==2,"usage_mode_only");const std::string mode=argv[1];
        require(mode=="pilot"||mode=="full"||mode=="high_pilot"||mode=="high","invalid_mode");
        const int minimum=(mode=="high"||mode=="high_pilot")?10:0;
        const Limits limit=(mode=="pilot"||mode=="high_pilot")?Limits{1000000ULL,1000000000ULL,5000000000ULL,90.0}:
            Limits{1000000000ULL,2000000000000ULL,8000000000000ULL,1500.0};
        const auto start=Clock::now();const auto input=seeds();const auto f=completion();
        Geometry geometry;geometry.build();
        std::atomic<int> next{0},completed{0},errors{0};
        std::vector<std::thread> workers;
        for(int w=0;w<3;++w)workers.emplace_back([&] {
            for(;;) {
                const int i=next.fetch_add(1);if(i>=9)break;
                try {
                    Search search(input[i],geometry,f,limit,minimum,start);std::string status="complete";
                    try {search.visit(0,input[i].r);}catch(const Capped& e){status=e.reason;}
                    search.output(status);if(status=="complete")++completed;
                } catch(const std::exception& e) {
                    ++errors;emit("{\"event\":\"error\",\"name\":\""+input[i].name+"\",\"reason\":\""+e.what()+"\"}");
                }
            }
        });
        for(auto& w:workers)w.join();
        emit("{\"event\":\"end\",\"mode\":\""+mode+"\",\"completed_seeds\":"+
            std::to_string(completed.load())+",\"errors\":"+std::to_string(errors.load())+
            ",\"seconds\":"+std::to_string(std::chrono::duration<double>(Clock::now()-start).count())+"}");
        return errors?3:(completed==9?0:2);
    } catch(const std::exception& e) {emit("{\"event\":\"fatal\",\"reason\":\""+std::string(e.what())+"\"}");return 4;}
}
