"""Build and replay integer exterior mixtures on the rank 6/7/8 canonical gradient lifts."""
from pathlib import Path
import argparse,gzip,hashlib,json,subprocess
import native
from quotients import put

W=Path('/private/tmp/levine-sharp-rank6-20261201')
HERE=Path(__file__).resolve().parent

def build(work=W):
    work.mkdir(parents=True,exist_ok=True)
    code=native.source('catalogue_gradients.cpp').decode()
    for a,b in native.EDITS['catalogue_gradients']:
        assert a in code;code=code.replace(a,b)
    loc='        remaining = (1024/static_cast<int>(orientations.size()))'
    assert code.count(loc)==1
    for name,inc in [('rank6_post','rank6_prices.inc'),('rank6_confirm','rank6_confirm.inc')]:
        export=name=='rank6_post'
        src=code.replace(loc,(HERE/inc).read_text()+'\n'+loc)
        src='#include <cmath>\n#include <fstream>\nint expected_gradient_remaining,observed_baseline,case_number;\nstd::ofstream certificate_output;\nstd::ifstream certificate_input;\n'+src
        src=src[:src.index('int main(int argc, char** argv)')]+'''int main(int argc,char** argv){
        initialize(); if(argc!=2)return 1;
        '''+('certificate_output.open(argv[1]); if(!certificate_output)return 1;' if export else 'certificate_input.open(argv[1]); if(!certificate_input)return 1;')+'''
        std::string line;
        while(std::getline(std::cin,line)){
            std::istringstream s(line);std::string tag;int id,n,w;
            if(!(s>>tag>>id>>n)||tag!="C"||n<=0) return 1;
            std::vector<int> rows;while(s>>w)rows.push_back(w);
            if(!s.eof()||rows.size()>12||rows.size()<6)return 4;
            observed_baseline=-1;expected_gradient_remaining=n;
            UniversalGradient probe(rows,gradient_cache);
            if(observed_baseline!=n||probe.remaining>n)return 2;
            std::cout<<id<<" "<<n<<" "<<probe.remaining<<"\\n";
            ++case_number;
        }
        '''+('certificate_output.close();return !certificate_output;' if export else 'certificate_input>>std::ws;return !certificate_input.eof();')+'\n}\n'
        file=work/(name+'.cpp');file.write_text(src);subprocess.run(['c++','-O3','-std=c++17',str(file),'-o',str(work/name)],check=True)

def audit(folder,work=W):
    data=(folder/'gradient.data').read_bytes();lines=data.splitlines()
    assert lines[-1].endswith(b' post-minor cut spaces');src=b'\n'.join(lines[:-1])+b'\n' if len(lines)>1 else b''
    proof=work/(folder.name+'.prices.txt')
    a=subprocess.run([str(work/'rank6_post'),str(proof)],input=src,stdout=subprocess.PIPE,check=True).stdout
    b=subprocess.run([str(work/'rank6_confirm'),str(proof)],input=src,stdout=subprocess.PIPE,check=True).stdout
    assert a==b;answers=b.splitlines();assert len(answers)==len(lines)-1
    passed=[];pending=[]
    for n,(x,y) in enumerate(zip(lines[:-1],answers)):
        label,i,old,*basis=x.split();j,k,left=map(int,y.split());assert label==b'C' and j==int(i) and k==int(old)
        if left:pending.append(x)
    put(folder/'exterior-mixtures.txt.gz',gzip.compress(proof.read_bytes(),mtime=0))
    put(folder/'exterior-check.data',b);put(folder/'exterior-pending.data',b'\n'.join(pending)+b'\n' if pending else b'')
    hashed=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
    r=dict(pin=native.PIN,cutoff='16/5',total=len(answers),pending=len(pending),checked=True,
           input_sha=hashed(folder/'gradient.data'),proof_sha=hashed(folder/'exterior-mixtures.txt.gz'),verification_sha=hashed(folder/'exterior-check.data'),pending_sha=hashed(folder/'exterior-pending.data'),checker_sha=hashed(work/'rank6_confirm.cpp'))
    put(folder/'exterior-receipt.json',(json.dumps(r,indent=2)+'\n').encode());print(r,flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('folders',type=Path,nargs='*');p.add_argument('--work',type=Path,default=W);a=p.parse_args();build(a.work)
    for folder in a.folders:audit(folder,a.work)
