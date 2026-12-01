"""Generate an equivalent high-rank scan with a Fourier bound on partial lifts."""
import argparse
from pathlib import Path
import native

FILTER=r'''
    static constexpr int filter_count=1+15+price_count;
    std::vector<std::array<int,filter_count>> filter_values;
    std::array<std::array<int,filter_count>,16> maximum{};
    std::array<std::vector<int>,16> branches;
    std::vector<unsigned char> lift_ok;

    void prepare_filter() {
        if (!filter_values.empty()) return;
        prepare_transforms();
        filter_values.resize(size);
        lift_ok.resize(size);
        for (auto &m:maximum) m.fill(-1000000000);
        for (int z=0;z<size;++z) {
            auto &v=filter_values[z];
            v[0]=5*fourier[z].total;
            for (int j=0;j<15;++j)
                v[j+1]=5*(fourier[z].total+fourier[z].extra[j]);
            for(int j=0;j<price_count;++j) v[j+16]=5*transforms[z][j];
            if (z && (! (z&15) || forbid[z])) continue;
            for(int j=0;j<filter_count;++j)
                maximum[z&15][j]=std::max(maximum[z&15][j],v[j]);
        }
    }

    bool mark_lifts(int members) {
        prepare_filter();
        for(auto& list:branches) list.clear();
        std::array<int,filter_count> total=filter_values[0];
        for(int s=1;s<16;++s) if (members&(1<<s)) {
            // A nonzero syndrome with no eligible lift excludes this section.
            if(maximum[s][0]==-1000000000) return false;
            for(int j=0;j<filter_count;++j) total[j]+=maximum[s][j];
        }
        std::array<int,filter_count> slack{};
        for(int j=0;j<filter_count;++j) {
            slack[j]=total[j]-(j==0 ? 30 : 32)*size;
            if(slack[j]<=0) return false;
        }
        screening_price=1;
        for(int j=2;j<filter_count;++j)if(slack[j]<slack[screening_price])screening_price=j;
        for(int z=1;z<size;++z) {
            int s=z&15;
            bool ok=s && (members&(1<<s)) && !forbid[z];
            if(ok) for(int j=0;j<filter_count;++j)
                if(maximum[s][j]-filter_values[z][j]>=slack[j]) {
                    ok=false;
                    break;
                }
            lift_ok[z]=ok;
            if(ok) branches[s].push_back(z);
        }
        for(int s=1;s<16;++s)
            if((members&(1<<s)) && branches[s].empty()) return false;
        return true;
    }
'''

def emit(path,*,k4=False):
    code=native.source("catalogue_gradients.cpp").decode()
    for before,after in native.EDITS["catalogue_gradients"]:
        assert before in code
        code=code.replace(before,after)
    tail=Path(__file__).with_name("high_tail.inc").read_text()
    changes=[
        ("    void extend(const std::vector<int>& normals",tail+"\n    void extend(const std::vector<int>& normals"),
        ("        if (depth == int(normals.size())) { inspect(terms, count, total); return; }","        if (depth == int(normals.size())) { inspect(terms, count, total); return; }\n        if (depth+2 == int(normals.size())) { finish_last_two(normals,depth,terms,count,total); return; }"),
        ("    void inspect(const std::array<int,16>& terms",FILTER+"\n    void inspect(const std::array<int,16>& terms"),
        ("            corrections.fill(-1);","            if (!mark_lifts(entry.first)) continue;\n            corrections.fill(-1);"),
        ("for (int feature=normals[depth]; feature<size; feature+=16)","for (int feature:branches[normals[depth]])"),
        ("if (forbid[member]) { allowed=false; break; }","if (!lift_ok[member]) { allowed=false; break; }")]
    if k4:
        core=Path(__file__).with_name("k4_screen.inc").read_text()
        changes.extend([
            ("    void prepare_filter() {",core+"\n    void prepare_filter() {"),
            ("        prepare_transforms();\n        filter_values.resize(size);","        prepare_cores();\n        prepare_transforms();\n        filter_values.resize(size);"),
            ("        ++uniform_survivors;","        ++uniform_survivors;\n        if (core_excludes(terms,count,total)) return;")])
    for before,after in changes:
        assert code.count(before)==1
        code=code.replace(before,after)
    path.write_text(code)

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("cpp",type=Path)
    p.add_argument("--k4",action="store_true")
    args=p.parse_args();emit(args.cpp,k4=args.k4)
