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
    beta=ell+x/128
    upper=F(1,4)+beta/32
    assert beta==F(19841,6144) and upper==F(68993,196608) and upper-F(7,20)==F(901,983040)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)
if __name__=='__main__':main()
