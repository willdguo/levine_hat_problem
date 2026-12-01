    // Exact sums after grounding one vertex in every graph component.
    // Component root flips translate the orientation syndrome by fixed masks.
    std::vector<int> cuts;
    int needed=0;
    void prepare(const Basis& space) {
        cuts=space.span();
        std::vector<std::array<int,2>> order;
        int best_total=0;
        for(int c:cuts){
            const auto &d=ranges(c);
            int hi=*std::max_element(d.begin(),d.end());int sum=0;for(int x:d)sum+=x;
            best_total+=hi;
            order.push_back({sum-1024*hi,c});
        }
        std::sort(order.begin(),order.end());for(size_t i=0;i<cuts.size();++i)cuts[i]=order[i][1];
        needed=best_total-6*static_cast<int>(cuts.size());
    }
    uint64_t surviving_orientations(const std::vector<int>& stars) {
        if(needed<=0)return 0;
        std::array<int,15> a{},b{};a.fill(-1);b.fill(-1);
        for(int v=0;v<int(stars.size());++v)for(int bits=stars[v];bits;bits&=bits-1){
            int j=first(bits);if(a[j]<0)a[j]=v;else if(b[j]<0)b[j]=v;else throw std::logic_error("excess endpoint");
        }
        std::array<int,30> path{};path.fill(-1);
        unsigned comps=0;Basis flips;
        for(int s=0;s<int(stars.size());++s)if(path[s]<0){
            int comp=0;std::vector<int> queue{s};path[s]=0;++comps;
            for(size_t k=0;k<queue.size();++k){
                int v=queue[k];comp|=stars[v];
                for(int bits=stars[v];bits;bits&=bits-1){
                    int j=first(bits),u=a[j]^b[j]^v;
                    if(u<0||u>=int(stars.size()))throw std::logic_error("bad endpoints");
                    if(path[u]<0){path[u]=path[v]^(1<<j);queue.push_back(u);}
                }
            }
            flips.add(syndrome[comp]);
        }
        if((1u<<(stars.size()-comps))!=cuts.size())throw std::logic_error("wrong graph rank");
        std::array<uint16_t,1024> loss{};int processed=0;
        for(int c:cuts){
            if(!c)continue;
            int neg=0;for(int bits=c;bits;bits&=bits-1){int j=first(bits);if(__builtin_parity(c&path[b[j]]))neg|=1<<j;}
            int key=syndrome[neg];const auto &d=ranges(c);
            int hi=*std::max_element(d.begin(),d.end());
            for(int o=0;o<1024;++o)loss[o]+=hi-d[o^key];
            if((++processed%8)==0 && *std::min_element(loss.begin(),loss.end())>=needed)return 0;
        }
        const auto H=flips.span();uint64_t count=0;std::array<bool,1024> seen{};
        for(int o=0;o<1024;++o)if(!seen[o]){
            uint64_t z=0;for(int t:H){z+=loss[o^t];seen[o^t]=true;}
            if(z<uint64_t(needed)*H.size()) count+=H.size();
        }
        return count;
    }
