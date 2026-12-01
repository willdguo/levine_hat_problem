"""Regenerate the exact physical census and the three family comparisons."""
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from hashlib import sha256
from itertools import product
import json,os,re,sys,subprocess,tempfile
from pathlib import Path
import numpy as np
import low
import high
from paired import certificate,chart,X

ROOT=Path(__file__).resolve().parent
def read(name):return json.loads((ROOT/name).read_bytes())
def digest(p):return sha256(p.read_bytes()).hexdigest()
def canonical(report):return json.loads(json.dumps(report))

def native(tmp):
    def high_check():
        path=tmp/'high'
        print('Generating rank 6-8 physical census',flush=True)
        high.run(path)
        assert json.loads((path/'result.json').read_bytes())==read('high_expected.json')
        assert digest(path/'quotients.data')==digest(ROOT/'quotients.data')
    def low_check():
        path=tmp/'low'
        print('Generating rank 1-5 physical census and all 59 triangle comparisons',flush=True)
        subprocess.run([sys.executable,'-B',str(ROOT/'low.py'),str(path),'--quotients',str(ROOT/'quotients.data')],check=True)
        assert json.loads((path/'low-verified.json').read_bytes())==read('low_expected.json')
    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs=[pool.submit(f) for f in (high_check,low_check)]
        for job in jobs:job.result()

def existing(h,l):
    a=read('high_expected.json');b=read('low_expected.json')
    assert all(digest(h/n)==v for n,v in a['hashes'].items())
    assert digest(l/'low.data')==b['low_sha'] and digest(h/'quotients.data')==b['quotient_sha']
    table=low.classify(l,ROOT/'extra-prices.json')
    assert all(b[k]==v for k,v in table.items())
    count=re.search(r'checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z',(l/'low.log').read_text())
    assert count and tuple(map(int,count.groups()))==(b['tested'],b['graph_candidates'],b['raw'])
    print('Verified two native transcripts, all prices and all triangle structures',flush=True)

def main():
    assert __debug__
    if sys.platform=='darwin' and Path('/usr/bin/c++').is_file():os.environ['PATH']='/usr/bin:'+os.environ.get('PATH','')
    args=sys.argv[1:]
    if len(args)==3 and args[0]=='--existing':existing(Path(args[1]).resolve(),Path(args[2]).resolve())
    else:
        assert not args
        with tempfile.TemporaryDirectory(prefix='levine-4921-census-') as tmp:native(Path(tmp))
    ell=F(4921,1524);C=F(727,224);M=F(13,4);T=F(155,48);x=M-ell;e=3*x/4;k=13*x/32
    assert high.PIN==low.PIN==read('low_expected.json')['pin']==read('high_expected.json')['pin']
    assert read('high_expected.json')['surviving_physical_orientations']==0 and read('low_expected.json')['surviving_classes']==62
    assert x==F(8,381) and k==F(13,1524) and e==F(2,127) and 2*e<F(1,8) and 8*(F(1,2)-2*e)>M
    assert 3*(T-ell)/4==F(1,8128)<F(13,32)*(M-T)
    assert 65**44<2*64**44 and e<F(5,64) and F(5,64)-7*k-F(3,176)==F(367,268224)
    assert ell-3-F(13,64)-x==F(119,24384)>0
    triples=list(product((-1,1),repeat=3))
    for s in triples:
        if len(set(s))==1:continue
        a=next(i for i in range(3) if s[i]==1 and s[(i+1)%3]==-1)
        count=0
        for o in triples:
            if len(set(o))==1:continue
            j=next(i for i in range(3) if o[i]==1 and o[(i-1)%3]==-1)
            count+=int(s[j]*o[a]==1)
        assert count==5
    E,K=5*x/4,2*x/3
    assert E==F(10,381) and K==F(16,1143) and 2*E<F(1,16)<F(3,32)
    assert F(3,16)-E-K>0 and F(12,32)-2*(2*(E+K)+F(1,16))==F(407,4572)>0
    for choices,value in [((2,4),F(77861,195072)),((4,4),F(77221,195072))]:
        _,v=chart(choices);z=np.asarray(X);m=np.ptp(z,axis=1)>0;v=z@np.asarray(v).T
        assert min(v[m].max(1))==min(-v[m].min(1))==12
        for merged in (None,(0,1),(0,2)):
            u,_=certificate(choices,E,K,merged);assert u==value<F(2,5)
        print('Cycle tie rule',choices,'at most',value,flush=True)
    for args,name in [([], 'release_4921_standard.jsonl'),(['--extra'],'release_4921_overlaps.jsonl')]:
        print('Regenerating',name,flush=True)
        witness=subprocess.check_output([sys.executable,'-B',str(ROOT/'physical_book_check.py'),'--cutoff',str(ell),*args])
        result=[json.loads(a) for a in witness.splitlines()]
        assert result==[json.loads(a) for a in (ROOT/name).read_bytes().splitlines()]
        assert len(result)==(189 if args else 5) and sum(r['result']=='pass' for r in result)==(24 if args else 5)
        assert all(F(r['ceiling'])<=ell if r['result']=='pass' else F(r['cost'])>=F(7,2)*(C-ell) for r in result)
    assert F(7,2)*(C-ell)==F(1411,24384)
    upper=F(1,4)+ell/32
    assert upper==F(17113,48768) and upper-F(7,20)==F(221,243840)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)

if __name__=='__main__':main()
