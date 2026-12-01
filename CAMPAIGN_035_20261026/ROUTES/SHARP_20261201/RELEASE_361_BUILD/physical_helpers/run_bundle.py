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
        with tempfile.TemporaryDirectory(prefix='levine-361-census-') as tmp:native(Path(tmp))
    ell=F(361,112);C=F(727,224);M=F(13,4);T=F(155,48);x=M-ell;e=3*x/4;k=13*x/32
    assert high.PIN==low.PIN==read('low_expected.json')['pin']==read('high_expected.json')['pin']
    assert read('high_expected.json')['surviving_physical_orientations']==0 and read('low_expected.json')['surviving_classes']==62
    assert x==F(3,112) and k==F(39,3584) and e==F(9,448) and 2*e<F(1,8) and 8*(F(1,2)-2*e)>M
    assert 3*(T-ell)/4==F(1,224)<F(13,32)*(M-T)
    assert 65**44<2*64**44 and e<F(5,64) and F(5,64)-6*k-F(9,16*44)==F(1,19712)
    from math import factorial
    assert sum(F(17,10)**i/factorial(i) for i in range(6))>F(16,3)
    assert sum(F(23,5)**i/factorial(i) for i in range(9))>F(3584,39)
    assert 81<F(3584,39)
    heavy=F(3,16)*F(17,10);light=F(23,5)*k
    assert light<heavy and 3*heavy/16+9*light/16==F(25209,286720)<F(9,100)
    assert heavy+F(27,64)==F(237,320)>F(3,5)
    assert ell/8-F(3,10)-F(13,128)==F(3,2240)>0
    assert ell-3-F(13,64)==F(9,448)>x/3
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
    from zipfile import ZipFile
    import shutil
    with tempfile.TemporaryDirectory(prefix='levine-cycle-400-') as folder:
        checker=Path(folder);z=ZipFile(ROOT/'cycle_joint.zip')
        assert all(not Path(n).is_absolute() and '..' not in Path(n).parts for n in z.namelist())
        z.extractall(checker);shutil.copy(ROOT/'verify_cycle_361.py',checker/'verify_cycle_361.py')
        subprocess.run([sys.executable,'-B',str(checker/'verify_cycle_361.py')],check=True)
    for args,name in [([], 'release_361_standard.jsonl'),(['--extra'],'release_361_overlaps.jsonl')]:
        print('Regenerating',name,flush=True)
        witness=subprocess.check_output([sys.executable,'-B',str(ROOT/'physical_book_check.py'),'--cutoff',str(ell),*args])
        result=[json.loads(a) for a in witness.splitlines()]
        assert result==[json.loads(a) for a in (ROOT/name).read_bytes().splitlines()]
        assert len(result)==(189 if args else 5) and sum(r['result']=='pass' for r in result)==(72 if args else 5)
        assert all(F(r['ceiling'])<=ell if r['result']=='pass' else F(r['cost'])>=F(7,2)*(C-ell) for r in result)
    assert F(7,2)*(C-ell)==F(5,64)
    upper=F(1,4)+ell/32
    assert upper==F(1257,3584) and upper-F(7,20)==F(13,17920)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)

if __name__=='__main__':main()
