        observed_baseline=1024/static_cast<int>(orientations.size())*static_cast<int>(alive.size());
        if(observed_baseline!=expected_gradient_remaining) throw std::logic_error("baseline changed");
        // For each orientation, the true minimum exterior load is bounded
        // by every nonnegative rational mixture of the fifteen exterior loads.
        // H[r] is the signed sum on the cut at Walsh frequency r.
        using Spectrum=std::array<int8_t,16>;
        std::vector<int> failures;
        for(int o:alive){
            std::vector<std::vector<Spectrum>> spectra(size);
            for(int m=0;m<size;++m)for(int key:stored[m]){
                Spectrum h{};
                int neg=cache.walsh.representative[o^key],cut=cut_words[m];
                for(int r=0;r<16;++r)
                    h[r]=weight(cut)-2*weight(cut&(neg^cache.walsh.character[r]));
                spectra[m].push_back(h);
            }
            std::array<double,16> prob{};
            for(int a=1;a<16;++a)prob[a]=1.0/15;
            bool priced=false;
            for(int pass=0;pass<48 && !priced;++pass){
                std::array<int32_t,16> weights{},gradient{};
                int mass=0;
                for(int a=1;a<16;++a){weights[a]=std::lround(65536*prob[a]);mass+=weights[a];}
                int64_t total=0;
                for(const auto &group:spectra){
                    int best=-1,argmax=0,argmin=0;
                    const Spectrum *opt=nullptr;
                    for(const auto &h:group){
                        int hi=-2000000,lo=2000000,imax=0,imin=0;
                        for(int r=0;r<16;++r){
                            int x=mass*h[r];
                            for(int a=1;a<16;++a)x-=weights[a]*h[r^a];
                            if(x>hi){hi=x;imax=r;}
                            if(x<lo){lo=x;imin=r;}
                        }
                        if(hi-lo>best){best=hi-lo;argmax=imax;argmin=imin;opt=&h;}
                    }
                    total+=best;
                    for(int a=1;a<16;++a)gradient[a]+=(*opt)[argmax]-(*opt)[argmax^a]-(*opt)[argmin]+(*opt)[argmin^a];
                }
                if(5*total<=64LL*size*mass){
                    priced=true;
                    certificate_output<<case_number<<' '<<o<<" 1";
                    for(int a=1;a<16;++a)certificate_output<<' '<<weights[a];
                    certificate_output<<'\n';
                    break;
                }
                double z=0,step=1.4/std::sqrt(1.+pass/4.);
                for(int a=1;a<16;++a){prob[a]*=std::exp(-step*gradient[a]/size);z+=prob[a];}
                for(int a=1;a<16;++a)prob[a]/=z;
            }
            if(!priced){failures.push_back(o);certificate_output<<case_number<<' '<<o<<" 0\n";}
        }
        alive.swap(failures);
