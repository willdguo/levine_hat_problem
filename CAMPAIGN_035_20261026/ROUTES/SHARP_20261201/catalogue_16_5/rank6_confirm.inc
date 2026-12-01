        observed_baseline=1024/static_cast<int>(orientations.size())*static_cast<int>(alive.size());
        if(observed_baseline!=expected_gradient_remaining)throw std::logic_error("baseline changed");
        std::vector<int> failures;
        for(int o:alive){
            int number,orient,pass;
            if(!(certificate_input>>number>>orient>>pass) || number!=case_number || orient!=o || (pass!=0 && pass!=1))
                throw std::logic_error("bad certificate header");
            if(!pass){failures.push_back(o);continue;}
            // Evaluate literal exterior weights on every crossing set.  This evaluator
            // uses neither the Walsh-transform pricing formula nor its adaptive search.
            std::array<int32_t,15> weights{};
            int mass=0;
            for(int a=1;a<=15;++a){
                int u;
                if(!(certificate_input>>u) || u<0 || u>65536)throw std::logic_error("bad weight");
                mass+=u;
                for(int v=1;v<=15;++v) if(weight(a&v)&1)weights[v-1]+=u;
            }
            if(mass<=0 || mass>65600)throw std::logic_error("bad mass");
            std::array<int32_t,32768> cost{};
            for(int x=1;x<32768;++x) cost[x]=cost[x&(x-1)]+weights[first(x)];
            int64_t total=0;
            for(int m=0;m<size;++m){
                int hi_range=-1;
                for(int k:stored[m]){
                    int hi=-1,lo=10000000;
                    for(int pattern:cache.walsh.character){
                        int v=cost[cut_words[m]&(cache.walsh.representative[o^k]^pattern)];
                        hi=std::max(v,hi);lo=std::min(v,lo);
                    }
                    hi_range=std::max(hi_range,hi-lo);
                }
                if(hi_range<0)throw std::logic_error("empty signed cut");
                total+=hi_range;
            }
            if(5*total>16LL*size*mass)throw std::logic_error("invalid exterior weights");
        }
        alive.swap(failures);
