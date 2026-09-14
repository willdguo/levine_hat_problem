#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

using P=std::array<int,14>;
using M=std::array<int,8>;
struct Rational { int64_t n,d; };
struct Seed { std::string id,pairs; int64_t n,d; size_t size; };
struct Member { std::string id; int64_t n,d; };
std::vector<M> matrices;
std::vector<int> masks;
void require(bool ok,const std::string& s) { if(!ok) throw std::runtime_error(s); }
int par(int n) { int r=0; while(n) {r^=n&1;n>>=1;}return r; }

// Independently enumerate all 512 binary matrices, retaining bijections.
void make_actions() {
    for(int code=0;code<512;++code) {
        M m{};std::set<int> image;
        for(int a=0;a<8;++a) {
            int b=0;
            for(int row=0;row<3;++row) b|=par(a&((code>>(3*row))&7))<<row;
            m[a]=b;image.insert(b);
        }
        if(image.size()==8) matrices.push_back(m);
    }
    for(int q=0;q<128;++q) {
        int sum=0;for(int a=1;a<8;++a) if(q&(1<<(a-1))) sum^=a;
        if(sum==0) masks.push_back(q);
    }
    require(matrices.size()==168 && masks.size()==16,"action cardinalities");
    require(masks==std::vector<int>({0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127}),"literal H");
}

uint64_t encode(const P&p) {uint64_t k=0;for(int c:p) k=(k<<4)|unsigned(c);return k;}
P decode(uint64_t k) {P p{};for(int i=13;i>=0;--i){p[i]=k&15;k>>=4;}require(k==0,"oversized key");return p;}
int validate(const P&p) {
    int largest=-1;
    for(int i=0;i<14;++i) {
        require(p[i]>=0 && p[i]<=largest+1,"noncanonical tuple");largest=std::max(largest,p[i]);
        if(i%2) require(p[i]!=p[i-1],"unseparated tuple");
    }
    require(largest>=1 && largest<14,"class boundary");return largest+1;
}
uint64_t transform(const P&p,const M&m,int q) {
    P raw{},c{};
    for(int a=1;a<8;++a) for(int b=0;b<2;++b)
        raw[2*(m[a]-1)+b]=p[2*(a-1)+(b^((q>>(a-1))&1))];
    int lookup[14];std::fill(lookup,lookup+14,-1);int next=0;
    for(int i=0;i<14;++i) {
        if(lookup[raw[i]]<0) lookup[raw[i]]=next++;
        c[i]=lookup[raw[i]];
    }
    validate(c);return encode(c);
}
std::vector<uint64_t> orbit(const P&p) {
    std::vector<uint64_t> result;result.reserve(2688);
    for(const M&m:matrices) for(int q:masks) result.push_back(transform(p,m,q));
    std::sort(result.begin(),result.end());result.erase(std::unique(result.begin(),result.end()),result.end());
    return result;
}

// Original objective via subset dynamic programming, not Gray-code updates.
Rational original_score(const P&p) {
    int C=validate(p);int contribution[14][8]={};
    for(int x=0;x<8;++x) for(int token=0;token<14;++token) {
        int a=token/2+1,b=token%2;
        if((par(a&x)+b)%2) ++contribution[p[token]][x];
    }
    std::vector<std::array<int,8>> totals(size_t(1)<<C);
    int64_t sum=0;
    for(int assignment=0;assignment<(1<<C);++assignment) {
        if(assignment) {
            int remainder=assignment&(assignment-1), selected=assignment^remainder,c=0;
            while((1<<c)!=selected) ++c;
            for(int x=0;x<8;++x) totals[assignment][x]=totals[remainder][x]+contribution[c][x];
        }
        int best=0;for(int x=0;x<8;++x) best=std::max(best,totals[assignment][x]);sum+=best;
    }
    int64_t den=int64_t(1)<<C,g=std::gcd(sum,den);return {sum/g,den/g};
}
P from_pairs(const std::string&s) {
    require(s.size()==14,"seed length");P p{};int labels[14];std::fill(labels,labels+14,-1);int next=0;
    for(int i=0;i<14;++i) {int raw=s[i]-'0';require(raw>=0 && raw<14,"seed class label");if(labels[raw]<0)labels[raw]=next++;p[i]=labels[raw];}
    validate(p);return p;
}
std::string hexkey(const P&p) {std::string s;for(int c:p)s+="0123456789abcd"[c];return s;}
void print_tuple(std::ostream&o,const P&p) {o<<'"';for(int i=0;i<14;++i){if(i)o<<',';o<<p[i];}o<<'"';}

int main(int argc,char**argv) {
    try {
        require(argc==5,"usage: verify representatives.csv orbit_certificate.csv catalogue.csv verification_summary.txt");
        make_actions();
        const std::vector<Seed> seeds={
            {"M1","01010203043141",161,32,1344},
            {"M2","01010203134323",161,32,2688},
            {"M3","01010203314104",161,32,1344},
            {"M4","01012302121342",161,32,2688},
            {"M5","01020304122434",161,32,2688},
            {"M6","01021203132404",161,32,2688},
            {"N3","01020304142435",161,32,1344},
            {"N7","01023504142403",161,32,1344},
            {"U","01021203141506",321,64,1344},
            {"S1","01010203131303",81,16,672},
            {"S0","01012302121303",81,16,1344},
            {"S2","01012304141404",81,16,112},
            {"S3","01020304142434",81,16,448},
            {"S4","01020304142454",81,16,1344}
        };
        std::map<uint64_t,Member> expected;
        std::map<uint64_t,Seed> seed_minima;
        std::map<std::string,std::vector<uint64_t>> seed_orbits;
        for(const auto&s:seeds) {
            P p=from_pairs(s.pairs);Rational r=original_score(p);
            require(r.n==s.n && r.d==s.d,"seed score "+s.id);
            auto images=orbit(p);require(images.size()==s.size,"seed orbit size "+s.id);
            require(seed_minima.emplace(images.front(),s).second,"duplicate seed minimum");
            seed_orbits[s.id]=images;
            for(uint64_t k:images) require(expected.emplace(k,Member{s.id,s.n,s.d}).second,"overlapping seed orbits");
        }
        require(expected.size()==21392,"high catalogue cardinality");

        // Generate the literal sharp catalogue with its own template-specific masks.
        const std::vector<std::string> templates={"01012302121303","01010203131303","01012304141404","01020304142434","01020304142445"};
        const std::vector<std::string> sharp_ids={"S0","S1","S2","S3","S4"};
        std::set<uint64_t> literal_sharp;
        for(int t=0;t<5;++t) {
            P p=from_pairs(templates[t]);std::set<uint64_t> literal;
            for(int q=0;q<128;++q) {
                bool allowed=t<3 ? (!par(q&75) && !par(q&51)) :
                    (par(q&75)==(t==4?1:0) && !par(q&45) && !par(q&30));
                if(allowed) for(const auto&m:matrices) literal.insert(transform(p,m,q));
            }
            std::vector<uint64_t> sorted(literal.begin(),literal.end());
            require(sorted==seed_orbits.at(sharp_ids[t]),"literal sharp template "+std::to_string(t));
            for(uint64_t k:literal) require(literal_sharp.insert(k).second,"literal sharp overlap");
        }
        require(literal_sharp.size()==3920,"literal sharp total");

        // Exact independent domain count by number of classes.
        int64_t stirling[15][15]={};stirling[0][0]=1;
        for(int n=1;n<=14;++n) for(int c=1;c<=n;++c) stirling[n][c]=c*stirling[n-1][c]+stirling[n-1][c-1];
        int64_t domain[15]={}, covered[15]={};
        const int choose[8]={1,7,21,35,35,21,7,1};
        for(int c=0;c<=14;++c) for(int j=0;j<=7;++j) domain[c]+=(j%2?-1:1)*choose[j]*stirling[14-j][c];
        require(domain[0]==0 && domain[1]==0,"domain lower boundary");

        std::ifstream input(argv[1]);require(bool(input),"input open");std::string line;
        std::getline(input,line);require(line=="key,tuple,classes,score_num,score_den","input header");
        std::ofstream certificate(argv[2]);require(bool(certificate),"certificate open");
        certificate<<"key,tuple,classes,score_num,score_den,orbit_size\n";
        std::set<uint64_t> minima,high_minima;uint64_t record_count=0;uint64_t previous=0;
        while(std::getline(input,line)) {
            require(!line.empty(),"empty representative record");
            size_t comma=line.find(','), quote_end=line.find('"',comma+2);
            require(comma==14 && line[comma+1]=='"' && quote_end!=std::string::npos,"record format");
            uint64_t k=std::stoull(line.substr(0,comma),nullptr,16);P p=decode(k);int C=validate(p);
            require(hexkey(p)==line.substr(0,comma),"hex key encoding");
            std::ostringstream exact_tuple;print_tuple(exact_tuple,p);
            require(line.substr(comma+1,quote_end-comma)==exact_tuple.str(),"decimal tuple identity");
            std::string tail=line.substr(quote_end+2);std::replace(tail.begin(),tail.end(),',',' ');
            std::istringstream values(tail);int declared_C;int64_t declared_n,declared_d;std::string excess;
            require(bool(values>>declared_C>>declared_n>>declared_d) && !(values>>excess),"score fields");
            require(declared_C==C && declared_d>0,"class or denominator field");
            require(record_count==0 || k>previous,"input ordering or duplicate");previous=k;
            Rational score=original_score(p);
            require(score.n==declared_n && score.d==declared_d,"independent representative score");
            auto images=orbit(p);
            require(images.front()==k,"representative is not orbit minimum");
            require(minima.insert(images.front()).second,"overlapping represented orbits");
            covered[C]+=images.size();
            if(score.n>5*score.d) {
                auto found=seed_minima.find(k);require(found!=seed_minima.end(),"unclassified above-five orbit");
                require(score.n==found->second.n && score.d==found->second.d && images.size()==found->second.size,"high orbit certificate boundary");
                require(high_minima.insert(k).second,"repeated high orbit");
            }
            certificate<<hexkey(p)<<',';print_tuple(certificate,p);
            certificate<<','<<C<<','<<score.n<<','<<score.d<<','<<images.size()<<'\n';
            ++record_count;if(record_count%10000==0) std::cerr<<"independently certified "<<record_count<<" orbits\n";
        }
        require(input.eof(),"input read failure");
        require(high_minima.size()==seeds.size(),"missing above-five seed orbit");
        int64_t total=0;
        for(int C=0;C<=14;++C) {require(covered[C]==domain[C],"incomplete domain coverage at class count "+std::to_string(C));total+=domain[C];}
        certificate.close();require(bool(certificate),"certificate write");

        std::ofstream catalogue(argv[3]);require(bool(catalogue),"catalogue open");
        catalogue<<"key,tuple,classes,score_num,score_den,orbit_id\n";
        std::map<std::pair<int64_t,int64_t>,uint64_t> histogram;
        uint64_t member_checks=0;
        for(const auto&entry:expected) {
            P p=decode(entry.first);const Member&m=entry.second;Rational score=original_score(p);
            require(score.n==m.n && score.d==m.d,"individual catalogue member original score");
            bool literal=literal_sharp.count(entry.first)!=0;
            require(literal==(score.n==81 && score.d==16),"entire sharp catalogue equality");
            catalogue<<hexkey(p)<<',';print_tuple(catalogue,p);
            catalogue<<','<<validate(p)<<','<<score.n<<','<<score.d<<','<<m.id<<'\n';
            ++histogram[{score.n,score.d}];++member_checks;
        }
        require(histogram[{81,16}]==3920 && histogram[{161,32}]==16128 && histogram[{321,64}]==1344 && histogram.size()==3,"complete high histogram");
        catalogue.close();require(bool(catalogue),"catalogue write");
        std::ofstream summary(argv[4]);require(bool(summary),"summary open");
        summary<<"status=candidate\nverification=PASS\nmatrices="<<matrices.size()<<"\nH_masks="<<masks.size()<<"\ncomplete_orbits="<<record_count<<"\ncomplete_separated_partitions="<<total<<"\nhigh_orbits="<<high_minima.size()<<"\nhigh_members="<<member_checks<<"\nsharp_members="<<literal_sharp.size()<<"\nnonsharp_high_members="<<member_checks-literal_sharp.size()<<'\n';
        for(int C=0;C<=14;++C) summary<<"classes="<<C<<" domain="<<domain[C]<<" covered="<<covered[C]<<'\n';
        for(const auto&s:seeds) summary<<"seed="<<s.id<<" score="<<s.n<<'/'<<s.d<<" orbit_size="<<s.size<<'\n';
        for(const auto&h:histogram) summary<<"score="<<h.first.first<<'/'<<h.first.second<<" members="<<h.second<<'\n';
        summary.close();require(bool(summary),"summary write");
        std::cout<<"PASS complete_domain="<<total<<" orbits="<<record_count<<" catalogue="<<member_checks<<'\n';
    } catch(const std::exception&e) {std::cerr<<"ERROR "<<e.what()<<'\n';return 1;}
}
