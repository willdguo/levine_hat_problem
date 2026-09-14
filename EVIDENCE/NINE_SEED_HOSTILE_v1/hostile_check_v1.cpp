// Hostile source-aware checking driver. Execute only after root registration.
// The sole project include is an explicitly allowed, hash-bound candidate input.
#define main candidate_entry_v1
#include "../PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp"
#undef main

static std::uint64_t checked_patterns=0, checked_prefixes=0, literal_prefixes=0;

static int independent_dot(int a,int x) {
    int s=0;
    for(int k=0;k<4;++k)s+=((a>>k)&1)*((x>>k)&1);
    return s%2;
}

// Odometer row costs, independent of active masks, demand masks, popcount,
// row_ones, and the candidate's min+k-max expression.
static void all_ternary(const Geometry& g) {
    std::array<int,15> digit{};
    std::array<int,16> original{},complemented{};
    std::uint64_t independent_sum=0;
    for(std::uint32_t code=0;code<14348907u;++code) {
        int left=100,right=100;
        for(int x=0;x<16;++x) {
            require(original[x]>=0&&original[x]<=15,"hostile_original_cost_domain");
            require(complemented[x]>=0&&complemented[x]<=15,"hostile_complement_cost_domain");
            left=std::min(left,original[x]);right=std::min(right,complemented[x]);
        }
        require(left+right==g.table[code],"hostile_entire_ternary_table");
        independent_sum+=left+right;
        if(code+1==14348907u)break;
        for(int a=0;a<15;++a) {
            int old=digit[a],next=(old+1)%3;digit[a]=next;
            for(int x=0;x<16;++x) {
                int p=independent_dot(a+1,x);
                int old_cost=old==0?0:(p!=old-1);
                int new_cost=next==0?0:(p!=next-1);
                int old_complement=old==0?0:(p!=2-old);
                int new_complement=next==0?0:(p!=2-next);
                original[x]+=new_cost-old_cost;
                complemented[x]+=new_complement-old_complement;
            }
            if(next)break;
        }
    }
    require(independent_sum==g.pair_sum,"hostile_geometry_checksum");
    emit("{\"event\":\"hostile_ternary\",\"patterns\":14348907,\"row_cases\":229582512,\"sum\":"+std::to_string(independent_sum)+"}");
}

static std::uint64_t direct_original(const Relation& relation,int frequencies,int used) {
    std::uint64_t numerator=0;
    for(unsigned assignment=0;assignment<(1u<<used);++assignment) {
        int best=-1;
        for(int x=0;x<16;++x) {
            int score=0;
            for(int a=1;a<=frequencies;++a)for(int b=0;b<2;++b)
                score+=int((assignment>>relation[2*(a-1)+b])&1)*(independent_dot(a,x)^b);
            best=std::max(best,score);
        }
        numerator+=best;
    }
    return numerator;
}

static void verify_prefix(Search& s,int frequencies,int used,bool direct) {
    ++checked_prefixes;
    std::uint64_t loss=0;
    for(unsigned m=0;m<(1u<<(used-1));++m) {
        // The full class-bit word has bit zero fixed to zero.
        const unsigned assignment=m*2;
        unsigned code=0;
        for(int a=frequencies;a>=1;--a) {
            int left=(assignment>>s.rel[2*(a-1)])&1;
            int right=(assignment>>s.rel[2*(a-1)+1])&1;
            code=3*code+(left==right?0:(left?2:1));
        }
        require(code==s.pattern[m],"hostile_pattern_induction");
        loss+=s.g.table[code];++checked_patterns;
    }
    require(loss==s.loss(used),"hostile_prefix_loss_sum");
    if(direct) {
        ++literal_prefixes;
        const auto score=direct_original(s.rel,frequencies,used);
        require(4*(score+loss)==std::uint64_t(3*frequencies)*(1u<<used),"hostile_original_normalization");
    }
}

// Independent token-by-token restricted-growth enumeration, to two outside pairs.
// It exercises the candidate's birth/update/undo operations, but does not use
// candidate visit(), pruning, or its pair-child loops.
static void token_probe(Search& s,int token,int used) {
    if(token%2==0)verify_prefix(s,token/2,used,token<=16);
    if(token==18)return;
    for(int c=0;c<=used;++c) {
        if(token%2&&c==s.rel[token-1])continue;
        int next=used+(c==used);
        if(next>used)s.expand(used);
        s.rel[token]=c;
        if(token%2)s.change(token/2+1,next,s.rel[token-1],c,1);
        token_probe(s,token+1,next);
        if(token%2)s.change(token/2+1,next,s.rel[token-1],c,-1);
    }
    s.rel[token]=-1;
}

static void fresh_path(Search& s,int used) {
    for(int a=8;a<=15;++a) {
        s.rel[2*(a-1)]=used;s.rel[2*(a-1)+1]=used+1;
        s.expand(used);s.expand(used+1);
        s.change(a,used+2,used,used+1,1);used+=2;
        verify_prefix(s,a,used,false);
    }
    require(used==s.seed.r+16,"hostile_maximum_class_path");
}

int main(int argc,char**argv) {
    try {
        require(argc==2,"hostile_mode_required");
        const std::string mode=argv[1];
        if(mode=="replay") {
            char name[]="hostile_replay",full[]="full";char* args[]={name,full};
            return candidate_entry_v1(2,args);
        }
        require(mode=="checks","hostile_mode_invalid");
        Geometry g;g.build();all_ternary(g);
        const auto f=completion();const auto input=seeds();
        const Limits limits{1000000000ULL,2000000000000ULL,8000000000000ULL,1500.0};
        for(const auto& seed:input) {
            Search p(seed,g,f,limits,0,Clock::now());
            token_probe(p,14,seed.r);
            verify_prefix(p,7,seed.r,true);
            Search high(seed,g,f,limits,0,Clock::now());
            fresh_path(high,seed.r);
        }
        emit("{\"event\":\"hostile_checks_end\",\"status\":\"PASS\",\"checked_prefixes\":"+
            std::to_string(checked_prefixes)+",\"checked_representative_patterns\":"+
            std::to_string(checked_patterns)+",\"literal_original_prefixes\":"+std::to_string(literal_prefixes)+"}");
        return 0;
    }catch(const std::exception& e) {
        emit("{\"event\":\"hostile_failure\",\"reason\":\""+std::string(e.what())+"\"}");return 5;
    }
}
