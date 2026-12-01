"""Solve a small exterior-price cutting-plane problem on residual orientations only."""
import argparse,gzip,json,sys,subprocess
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import rank6_post as post
from quotients import put

def build(work):
    post.build(work)
    cpp=(work/'rank6_post.cpp').read_text()
    start=cpp.index('            std::array<double,16> prob{};')
    end=cpp.index('            if(!priced)failures',start) if '            if(!priced)failures' in cpp[start:] else cpp.index('            if(!priced){',start)
    cpp=cpp[:start]+'''            std::cout<<"Q "<<case_number<<" "<<o<<" "<<size<<std::endl;
            bool priced=false;
            while(true){
                int cmd; if(!(std::cin>>cmd))throw std::logic_error("missing query");
                if(cmd==0)break;
                std::array<int,16> w{},gr{};int mass=0;
                for(int a=1;a<16;++a){std::cin>>w[a];if(w[a]<0||w[a]>65536)throw std::logic_error("bad price");mass+=w[a];}
                if(mass<=0||mass>65600)throw std::logic_error("bad norm");
                int64_t total=0;
                for(const auto &group:spectra){
                    int best=-1,imax=-1,imin=-1;const Spectrum* besth=nullptr;
                    for(const auto& h:group){
                        int maxv=-3000000,minv=3000000,im=-1,in=-1;
                        for(int r=0;r<16;++r){
                            int v=mass*h[r];for(int a=1;a<16;++a)v-=w[a]*h[r^a];
                            if(v>maxv){maxv=v;im=r;} if(v<minv){minv=v;in=r;}
                        }
                        if(maxv-minv>best){best=maxv-minv;imax=im;imin=in;besth=&h;}
                    }
                    total+=best;
                    for(int a=1;a<16;++a)gr[a]+=(*besth)[imax]-(*besth)[imax^a]-(*besth)[imin]+(*besth)[imin^a];
                }
                std::cout<<"V "<<total;
                for(int a=1;a<16;++a)std::cout<<" "<<gr[a];std::cout<<std::endl;
                if(5*total<=64LL*size*mass){
                    priced=true;certificate_output<<case_number<<' '<<o<<" 1";
                    for(int a=1;a<16;++a)certificate_output<<' '<<w[a];certificate_output<<'\\n';break;
                }
            }
''' +cpp[end:]
    cpp=cpp.replace('std::getline(std::cin,line)','std::getline(cases,line)').replace('if(argc!=2)return 1;','if(argc!=3)return 1;std::ifstream cases(argv[2]); if(!cases)return 1;').replace('std::cout<<id<<" "<<n','std::cout<<"END "<<id<<" "<<n')
    out=work/'gradient_oracle.cpp';out.write_text(cpp);subprocess.run(['c++','-std=c++17','-O3',str(out),'-o',str(work/'gradient_oracle')],check=True)

def run(folder,work):
    inputs=folder/'exterior-pending.data'
    rows=inputs.read_bytes().splitlines();proof=work/(folder.name+'.bundle.txt')
    p=subprocess.Popen([str(work/'gradient_oracle'),str(proof),str(inputs)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
    out=[];statuses={}
    try:
        while ln:=p.stdout.readline():
            msg=ln.split()
            if msg[0]=='END':out.append(' '.join(msg[1:])+'\n');continue
            assert msg[0]=='Q';_,i,o,size=msg;size=int(size);A=[];w=np.full(15,1/15);sent=set()
            status='round-limit'
            for step in range(128):
                weights=np.rint(65536*w).astype(int)
                if tuple(weights) in sent:
                    status='stalled';break
                sent.add(tuple(weights))
                p.stdin.write('1 '+' '.join(map(str,weights))+'\n');p.stdin.flush()
                val=p.stdout.readline().split();assert val[0]=='V';total=int(val[1]);g=np.array(list(map(int,val[2:])))
                assert g@weights==total
                if 5*total<=64*size*sum(weights):status='certified';break
                A.append(g/(4*size))
                opt=linprog([0.]*15+[1.],A_ub=np.column_stack((A,-np.ones(len(A)))),b_ub=np.zeros(len(A)),A_eq=[[1]*15+[0]],b_eq=[1.],bounds=[(0,1)]*15+[(0,None)],method='highs',options={'threads':1})
                if not opt.success:status='lp-failed';break
                if opt.fun>3.2+1e-8:status='gradient-intrinsic';break
                w=np.clip(opt.x[:15],0,1)
                # A small denominator representation often hits a zero-margin supporting face exactly.
                for d in (1,2,3,4,5,6,8,10,12,16,20,24,30,32,40,48,60,64,120):
                    trial=np.rint(w*d).astype(int)
                    if max(abs(trial-w*d))<1e-7 and tuple(trial) not in sent:
                        w=trial/65536;break
            if status!='certified':p.stdin.write('0\n');p.stdin.flush()
            statuses[status]=statuses.get(status,0)+1
        assert p.wait()==0 and len(out)==len(rows)
    finally:
        if p.poll() is None:p.kill();p.wait()
    answers=''.join(out).encode();fresh=subprocess.run([str(work/'rank6_confirm'),str(proof)],input=inputs.read_bytes(),stdout=subprocess.PIPE,check=True).stdout
    assert answers==fresh;put(folder/'bundle-prices.txt.gz',gzip.compress(proof.read_bytes(),mtime=0));put(folder/'bundle-check.data',answers)
    print(folder.name,len(rows),sum(int(x.split()[-1])>0 for x in out),statuses,flush=True)
if __name__=='__main__':
    pa=argparse.ArgumentParser();pa.add_argument('folders',nargs='*',type=Path);pa.add_argument('--work',type=Path,default=Path('/private/tmp/levine-sharp-rank6-bundle'));args=pa.parse_args();build(args.work)
    for fd in args.folders:run(fd,args.work)
