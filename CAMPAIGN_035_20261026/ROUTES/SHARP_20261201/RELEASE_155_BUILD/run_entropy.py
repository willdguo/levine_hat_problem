"""From the frozen main Git object, check the catalogue and the triangle, cycle and book steps."""
from fractions import Fraction as F
from pathlib import Path
import json,os,sys,subprocess,tempfile
import numpy as np
import scan
from paired import certificate,chart,X

ROOT=Path(__file__).resolve().parent
def main():
    assert __debug__
    if sys.platform=='darwin' and Path('/usr/bin/c++').is_file():os.environ['PATH']='/usr/bin:'+os.environ.get('PATH','')
    args=sys.argv[1:]
    if len(args)==2 and args[0]=='--existing':
        catalogue=scan.run(Path(args[1]).resolve(),verify_output=True)
    else:
        assert not args
        with tempfile.TemporaryDirectory(prefix='levine-155-census-') as home:catalogue=scan.run(Path(home))
    assert json.loads(json.dumps(catalogue))==json.loads((ROOT/'verified.json').read_bytes())
    ell=F(155,48);C=F(727,224);M=F(13,4);x=M-ell;e=3*x/4;k=13*x/32
    assert scan.L==ell and 2*e<F(1,8) and e+23*k<F(1,4) and 7*k<F(1,16)
    assert 8*(F(1,2)-2*e)>M and 3+F(13,64)<ell
    E,K=5*x/4,2*x/3
    assert 2*E<F(1,16)<F(3,32) and F(3,16)-E-K>0 and 2*(2*(E+K)+F(1,16))<F(12,32)
    for choices,answer in [((2,4),F(613,1536)),((4,4),F(19,48))]:
        cells,v=chart(choices);Z=np.asarray(X);S=Z@np.asarray(v).T;nonconstant=np.ptp(Z,axis=1)>0
        assert min(S[nonconstant].max(1))==min(-S[nonconstant].min(1))==12
        for merge in (None,(0,1),(0,2)):
            ub,_=certificate(choices,E,K,merge);assert ub==answer<F(2,5)
        print('Cycle tie rule',choices,'at most',answer,flush=True)
    for flag,file in [([], 'product_standard.jsonl'),(['--extra'],'product_overlaps.jsonl')]:
        print('Repricing',file,flush=True)
        data=subprocess.check_output([sys.executable,'-B',str(ROOT/'physical_book_check.py'),'--cutoff',str(ell),*flag])
        rows=[json.loads(ln) for ln in data.splitlines()]
        expected=[json.loads(ln) for ln in (ROOT/file).read_bytes().splitlines()]
        assert rows==expected
        assert all(F(row['ceiling'])<=ell if row['result']=='pass' else F(row['cost'])>=F(7,2)*(C-ell) for row in rows)
        assert len(rows)==(189 if flag else 5) and sum(r['result']=='pass' for r in rows)==(24 if flag else 5)
    assert 65**44<2*64**44 and e<F(5,64)
    assert F(5,64)-7*k-F(3,176)==F(31,16896)
    assert ell-3-F(13,64)-x==F(1,192)
    # Six opposite mixed words; for every mixed X exactly five have
    # positive product of the reciprocal reference selections.
    from itertools import product
    triples=list(product((-1,1),repeat=3))
    for sign in triples:
        if len(set(sign))==1:continue
        a=next(i for i in range(3) if sign[i]==1 and sign[(i+1)%3]==-1)
        hits=0
        for other in triples:
            if len(set(other))==1:continue
            j=next(i for i in range(3) if other[i]==1 and other[(i-1)%3]==-1)
            hits+=int(sign[j]*other[a]==1)
        assert hits==5
    beta=ell
    upper=F(1,4)+beta/32
    assert beta==F(155,48) and upper==F(539,1536) and upper-F(7,20)==F(7,7680)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)
if __name__=='__main__':main()
