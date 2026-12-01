    struct ForcedK4 {
        int doubled_test;
        std::vector<std::array<int,3>> loss_ft;
    };
    std::vector<ForcedK4> cores;
    bool cores_ready=false;
    void prepare_cores() {
        if (cores_ready) return;
        cores_ready=true;
        std::array<int,16> col{};
        for(int j=1;j<=15;++j)for(int i=0;i<dim;++i)
            col[j]|=((coord_words[1<<i]>>(j-1))&1)<<i;
        std::set<int> known;
        auto bit=[](int i){return 1<<(i-1);};
        for(int a=1;a<16;++a)for(int b=a+1;b<16;++b)for(int c=b+1;c<16;++c) {
            if((a^b)==c || (col[a]^col[b])!=col[a^b] ||
               (col[a]^col[c])!=col[a^c] || (col[b]^col[c])!=col[b^c])continue;
            const int core=bit(a)|bit(b)|bit(c)|bit(a^b)|bit(a^c)|bit(b^c);
            if(!known.insert(core).second)continue;
            std::array<int,3> cut{core^bit(a)^bit(b^c),core^bit(b)^bit(a^c),core^bit(c)^bit(a^b)};
            ForcedK4 screen{col[a]^col[b]^col[c],{}};
            screen.loss_ft.resize(size);
            for(int x=0;x<size;++x) {
                const int word=coord_words[x];
                for(int j=0;j<3;++j) {
                    if((word&core)!=cut[j])continue;
                    int m=0;
                    for(int s=1;s<16;++s) {
                        int score=weight(word&simplex[s])-2*((simplex[s]&core)==cut[j]);
                        m=std::max(m,score);
                    }
                    screen.loss_ft[x][j]=functions[word].total-m;
                }
            }
            for(int step=1;step<size;step*=2)
                for(int lo=0;lo<size;lo+=2*step)
                    for(int i=0;i<step;++i)for(int j=0;j<3;++j) {
                        auto &u=screen.loss_ft[lo+i][j], &v=screen.loss_ft[lo+i+step][j];
                        int t=u;
                        u+=v;v=t-v;
                    }
            cores.push_back(std::move(screen));
        }
    }
    bool core_excludes(const std::array<int,16>& terms,int count,int total) {
        for(const auto& core:cores) {
            if(std::find(terms.begin(),terms.begin()+count,core.doubled_test)!=terms.begin()+count)continue;
            std::array<int,3> loss{};
            for(int i=0;i<count;++i)
                for(int j=0;j<3;++j) loss[j]+=core.loss_ft[terms[i]][j];
            if(*std::min_element(loss.begin(),loss.end())>=total-6*size)return true;
        }
        return false;
    }
