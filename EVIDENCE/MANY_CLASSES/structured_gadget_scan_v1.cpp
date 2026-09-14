// Finite structured enumeration. The old generic search entry point is renamed
// and never called; only its exact score/merge/restriction helpers are reused.
#define main unused_generic_search_entry_point
#include "compression_search_v1.cpp"
#undef main
#include <map>

struct Origin { int q0_core_class, q1_core_class, detached_token; };
struct LocalScore { int normal; std::int64_t num,den; bool sharp; };
struct Record {
    Partition p;
    std::vector<Origin> origins;
    Evaluation eval;
    std::vector<LocalScore> local;
    bool none;
};

// Original core names: P=0, R=1, B_v=v+1 for v=1,...,7.
// q=8, a=1 in low-bit-first frequency labels.
Partition attached_and_split(int q0_class,int q1_class,int token) {
    Partition p{};
    for(int a=1;a<=15;++a) {
        if(a==8) {
            p[2*(a-1)]=q0_class; p[2*(a-1)+1]=q1_class;
        } else {
            int v=a&7;
            p[2*(a-1)]=(v==1)?0:1;
            p[2*(a-1)+1]=v+1;
        }
    }
    p[token]=9;
    if(canonicalize(p)!=10||!separated(p))
        throw std::runtime_error("Structured construction failed its defining constraints");
    return p;
}

void structured_derived_check() {
    auto g=attached_and_split(0,1,1);
    auto e=evaluate(g);
    std::map<std::int64_t,int> observed;
    for(auto m:e.merges) ++observed[m.drop];
    const std::map<std::int64_t,int> expected{
        {19,6},{41,2},{1,1},{-7,12},{-11,3},{37,12}
    };
    if(e.num!=10603||e.merges.size()!=36||observed!=expected||!none_sharp(g))
        throw std::runtime_error("New analytic G score/merge/nonsharp check failed");
    std::cout<<"New G check passed: 10603/1024, all 36 exact merge drops, all 15 nonsharp restrictions.\n";
}

void write_scan(const std::string &path,const std::vector<Record> &records,
                int unique_count,bool complete,double elapsed) {
    int admissible=0,witnesses=0,best=-1;
    for(std::size_t i=0;i<records.size();++i) if(records[i].none) {
        ++admissible;
        if(records[i].eval.minimum_drop>0) ++witnesses;
        if(best<0 || records[i].eval.minimum_drop>records[best].eval.minimum_drop ||
           (records[i].eval.minimum_drop==records[best].eval.minimum_drop &&
            records[i].eval.num>records[best].eval.num)) best=static_cast<int>(i);
    }
    std::ofstream o(path); if(!o) throw std::runtime_error("Cannot open structured result");
    o<<"{\n  \"schema\": \"structured-gadget-scan-v1\",\n"
     <<"  \"scope\": \"All ordered distinct q endpoint attachments to rho9 core classes, then one-token detachment\",\n"
     <<"  \"generated_cases\": 2160,\n  \"unique_partitions\": "<<unique_count
     <<",\n  \"processed_partitions\": "<<records.size()
     <<",\n  \"complete\": "<<(complete?"true":"false")
     <<",\n  \"elapsed_seconds\": "<<elapsed
     <<",\n  \"all_separated_by_construction\": true,\n  \"class_count\": 10,\n"
     <<"  \"none_sharp_partitions\": "<<admissible
     <<",\n  \"strict_loss_witnesses\": "<<witnesses
     <<",\n  \"best_admissible_record_index\": "<<best<<",\n  \"records\": [\n";
    for(std::size_t i=0;i<records.size();++i) {
        const auto &r=records[i];
        o<<(i?",\n":"")<<"    {\"record_index\":"<<i<<",\"token_class\":[";
        for(int j=0;j<30;++j) o<<(j?",":"")<<r.p[j];
        o<<"],\"origins\":[";
        for(std::size_t j=0;j<r.origins.size();++j) {
            auto t=r.origins[j];
            o<<(j?",":"")<<"{\"q0_core_class\":"<<t.q0_core_class
             <<",\"q1_core_class\":"<<t.q1_core_class
             <<",\"detached_token\":"<<t.detached_token<<"}";
        }
        o<<"],\"score_numerator\":"<<r.eval.num<<",\"score_denominator\":1024"
         <<",\"minimum_merge_drop_numerator\":"<<r.eval.minimum_drop
         <<",\"minimum_merge_drop_denominator\":1024"
         <<",\"none_sharp\":"<<(r.none?"true":"false")<<",\"local_scores\":[";
        for(std::size_t j=0;j<r.local.size();++j) {
            auto l=r.local[j];
            o<<(j?",":"")<<"{\"normal\":"<<l.normal<<",\"numerator\":"<<l.num
             <<",\"denominator\":"<<l.den<<",\"sharp\":"<<(l.sharp?"true":"false")<<"}";
        }
        o<<"],\"permitted_merges\":[";
        for(std::size_t j=0;j<r.eval.merges.size();++j) {
            auto m=r.eval.merges[j];
            o<<(j?",":"")<<"{\"left\":"<<m.left<<",\"right\":"<<m.right
             <<",\"score_numerator\":"<<m.num<<",\"score_denominator\":512"
             <<",\"original_minus_merged_numerator\":"<<m.drop<<"}";
        }
        o<<"]}";
    }
    o<<"\n  ]\n}\n";
    std::cout<<"Structured scan: "<<records.size()<<"/"<<unique_count
             <<" distinct partitions processed; none-sharp "<<admissible
             <<"; strict-loss witnesses "<<witnesses<<"; complete "<<(complete?"yes":"no")<<".\n";
    if(best>=0) std::cout<<"Best admissible record "<<best<<": "<<records[best].eval.num
                        <<"/1024; minimum merge drop "<<records[best].eval.minimum_drop<<"/1024.\n";
}

int main(int argc,char **argv) {
    try {
        if(argc!=2) throw std::runtime_error("Expected one structured result path");
        derived_checks(); structured_derived_check();
        std::map<Partition,std::vector<Origin>> family;
        for(int left=0;left<9;++left) for(int right=0;right<9;++right) if(left!=right)
            for(int token=0;token<30;++token)
                family[attached_and_split(left,right,token)].push_back({left,right,token});
        auto start=Clock::now();
        auto elapsed=[&](){return std::chrono::duration<double>(Clock::now()-start).count();};
        std::vector<Record> records; bool complete=true;
        for(const auto &item:family) {
            if(elapsed()>=120) {complete=false;break;}
            Record r; r.p=item.first; r.origins=item.second; r.eval=evaluate(r.p); r.none=true;
            for(int z=1;z<=15;++z) {
                auto v=vectors(r.p,z); auto n=numerator(v);
                std::int64_t den=std::int64_t(1)<<v.size(); bool sharp=(16*n==81*den);
                r.local.push_back({z,n,den,sharp}); if(sharp) r.none=false;
            }
            records.push_back(std::move(r));
        }
        write_scan(argv[1],records,static_cast<int>(family.size()),complete,elapsed());
        return 0;
    } catch(const std::exception &e) {std::cerr<<e.what()<<"\n";return 1;}
}
