// All mixed-output lookup tables on three input heads and one physical outside bit.
// Compile without NDEBUG. All numerator operations are on small signed integers.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>

using namespace std;
using Four = array<int,4>;
using Pattern = array<int,12>;
using Scores = array<signed char,64>;

struct Screening {
    Four atoms[12]; // Initialized in prepare().
    Four columns[12]{};
    Pattern labels{};
    array<int,7> count{};
    map<string,int> rare;

    void prepare(){
        int j=0;
        for(int word=1;word<7;++word) for(int u=0;u<2;++u)
            atoms[j++]={2*((word>>2)&1)-1,2*((word>>1)&1)-1,2*(word&1)-1,2*u-1};
    }

    int coarse(int n) const {
        Four v{}; int total=0; // Each of the four signs has mixed sum zero.
        for(int j=0;j<(1<<n);++j){
            total+=max({v[0],v[1],v[2],4,4+v[3]});
            if(j+1==(1<<n)) break;
            int b=__builtin_ctz(j+1);
            int delta=((j>>(b+1))&1)?-2:2;
            for(int k=0;k<4;++k) v[k]+=delta*columns[b][k];
        }
        return total;
    }

    pair<int,int> refined(int n) const {
        vector<int> row_max((n+2)*(n+2),0), pair_max(row_max.size(),0);
        for(int y=0;y<(1<<n);++y){
            Four v{};
            for(int j=0;j<12;++j){
                int z=2*((y>>labels[j])&1)-1;
                for(int k=0;k<4;++k) v[k]+=atoms[j][k]*z;
            }
            int hi=max({v[0],v[1],v[2]}),lo=min({v[0],v[1],v[2]});
            int row_base=max(4,hi),edge_base=max({hi-lo,4+max(hi,-lo),4+abs(v[3])});
            for(int e=0;e<4;++e){
                int w=y+(e<<n);
                for(int b=0;b<n+2;++b) for(int c=0;c<n+2;++c){
                    int du=4*(((w>>b)&1)-((w>>c)&1)), idx=b*(n+2)+c;
                    row_max[idx]+=max(row_base,v[3]+du);
                    pair_max[idx]+=max({edge_base,hi-v[3]-du,v[3]+du-lo});
                }
            }
        }
        return {*max_element(row_max.begin(),row_max.end()),*max_element(pair_max.begin(),pair_max.end())};
    }

    bool known(int n) const {
        for(int delta=1;delta<=2;++delta){
            array<array<int,12>,3> tally{};
            for(int s=0;s<12;++s) for(int j=0;j<3;++j)
                if(atoms[s][j]==1 && atoms[s][(j+delta)%3]==-1) ++tally[j][labels[s]];
            bool disjoint=true;
            for(int j=0;j<n;++j)
                if((tally[0][j]>0)+(tally[1][j]>0)+(tally[2][j]>0)>1) disjoint=false;
            if(disjoint) return true;
            for(int a=0;a<n;++a) for(int b=0;b<n;++b) for(int c=0;c<n;++c)
                if(a!=b && b!=c && a!=c && tally[0][a]+tally[1][b]+tally[2][c]>=11) return true;
        }
        return false;
    }

    string canonical() const {
        string best(12,'z');
        array<int,3> p={0,1,2};
        do for(int sign:{-1,1}){
            string word;
            array<int,12> name; name.fill(-1); int next=0;
            for(const auto &x:atoms){
                Four shifted={sign*x[p[0]],sign*x[p[1]],sign*x[p[2]],sign*x[3]};
                int i=int(find(begin(atoms),end(atoms),shifted)-begin(atoms)); assert(i<12);
                int j=labels[i]; if(name[j]<0) name[j]=next++;
                word+=char('a'+name[j]);
            }
            best=min(best,word);
        } while(next_permutation(p.begin(),p.end()));
        return best;
    }

    void check(int n){
        if(n<=3){++count[0];return;}
        if(5*coarse(n)<=2*(16<<n)){++count[1];return;}
        auto [a,b]=refined(n);
        if(5*a<=2*(64<<n)){++count[2];return;}
        if(known(n)){++count[3];return;}
        if(5*b<=2*(128<<n)){++count[4];return;}
        ++rare[canonical()];++count[5];
    }

    void extend(int i,int n){
        if(i==12){check(n);return;}
        for(int j=0;j<=n;++j){
            labels[i]=j;
            for(int k=0;k<4;++k) columns[j][k]+=atoms[i][k];
            extend(i+1,max(n,j+1));
            for(int k=0;k<4;++k) columns[j][k]-=atoms[i][k];
        }
    }
};

struct Monochrome {
    int n=0,words=0,number=0,best=0,weight=1;
    int differences[8][8]{},assignment[8]{};
    vector<int> score;

    void table(const string &pattern,const Screening &first){
        n=*max_element(pattern.begin(),pattern.end())-'a'+1;
        words=1<<(n+1);assert(n<=5 && words<=64);
        vector<Scores> signs(n+2),diffs;
        Scores heads{},u{};
        for(int y=0;y<words;++y){
            for(int j=0;j<=n;++j) signs[j][y]=2*((y>>j)&1)-1;
            signs[n+1][y]=-signs[n][y];
            Four h{};
            for(int i=0;i<12;++i) for(int k=0;k<4;++k)
                h[k]+=first.atoms[i][k]*signs[pattern[i]-'a'][y];
            heads[y]=max({h[0],h[1],h[2]});u[y]=h[3];
        }
        map<Scores,int> names;
        for(int a=0;a<n+2;++a) for(int b=0;b<n+2;++b){
            Scores v{};
            for(int y=0;y<words;++y) v[y]=signs[a][y]-signs[b][y];
            if(!names.count(v)){names[v]=int(diffs.size());diffs.push_back(v);}
            differences[a][b]=names[v];
        }
        number=int(diffs.size());score.reserve(number*number*number*number);
        for(const auto &a:diffs) for(const auto &b:diffs){
            Scores h1{};
            for(int y=0;y<words;++y) h1[y]=max(int(heads[y]),u[y]+a[y]+b[y]);
            for(const auto &c:diffs){
                Scores h2{};
                for(int y=0;y<words;++y) h2[y]=max(int(h1[y]),a[y]+c[y]);
                for(const auto &d:diffs){
                    int sum=0;
                    for(int y=0;y<words;++y) sum+=max(int(h2[y]),b[y]+d[y]);
                    score.push_back(sum);
                }
            }
        }
    }

    void extend(int i,int fresh){
        if(i<8){
            for(int j=0;j<=n+fresh;++j){
                assignment[i]=j;
                extend(i+1,fresh+int(j==n+fresh));
            }
            return;
        }
        int total=0,rep=1<<fresh;
        for(int relative=0;relative<rep;++relative){
            auto index=[&](int pos){int j=assignment[pos];return j<n?j:n+((relative>>(j-n))&1);};
            int key=0;
            for(int k=0;k<8;k+=2)
                key=key*number+differences[index(k)][index(k+1)];
            total+=score[key];
        }
        if(1LL*total*weight>1LL*best*rep){best=total; weight=rep;}
    }
};

int main(){
    Screening first; first.prepare();first.extend(0,0);
    const map<string,int> expected={{"aaabaacbcdcb",12},{"aababaccccbd",12},
        {"aabbaacdcdcb",12},{"aabcaabcbdbc",12},{"aabcaadcdbdc",6},
        {"aabcaadcdedc",6},{"aabcbadcddbc",6}};
    assert(first.rare==expected);
    int total=0;for(int j:first.count){total+=j;cout<<j<<" ";}cout<<"total "<<total<<"\n";
    assert(total==4213597);
    for(auto &entry:expected){
        Monochrome mono;mono.table(entry.first,first);mono.extend(0,0);
        int denominator=16*mono.words*mono.weight;
        if(entry.first=="aabcaadcdbdc")assert(64*mono.best==25*denominator);
        else assert(128*mono.best==51*denominator);
        cout<<entry.first<<" "<<entry.second<<" "<<mono.best<<"/"<<denominator<<"\n";
    }
}
