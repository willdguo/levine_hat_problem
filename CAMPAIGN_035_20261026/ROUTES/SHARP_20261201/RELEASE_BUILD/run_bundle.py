"""Run the full strict census from the embedded supplement and the pinned Git object."""
import json
import os
from pathlib import Path
import sys
import tempfile
from fractions import Fraction as F
import replay

ROOT=Path(__file__).resolve().parent

def main():
    if not __debug__: raise RuntimeError('Enable Python assertions')
    if sys.platform=='darwin' and Path('/usr/bin/c++').exists():
        os.environ['PATH']='/usr/bin:'+os.environ.get('PATH','')
    frozen=json.loads((ROOT/'expected.json').read_bytes())
    if len(sys.argv)==3 and sys.argv[1]=='--existing':
        result=replay.check(Path(sys.argv[2]).resolve(),existing=True)
    else:
        if len(sys.argv)!=1: raise SystemExit('Use no arguments for a fresh replay.')
        with tempfile.TemporaryDirectory(prefix='levine-census-') as path:
            result=replay.check(Path(path))
    assert json.loads(json.dumps(result))==frozen
    import constants
    C,d,H=F(727,224),F(1,64),F(1,2400)
    L=C-d;ell=L-H;gamma=F(1,56);x=F(13,4)-ell
    assert ell==F(frozen['cutoff']) and F(155,48)<=ell
    assert 2*(C-L)*F(7,4)==F(7,128) and H<F(1,448)
    assert 1-d/gamma==F(1,8) and 4*F(3,4)*x<1
    assert 8*(F(1,2)-3*x/2)>F(13,4)
    assert 16*(C-ell)/3<F(1,6) and C-ell<F(1,28)
    beta=max(L,ell+(d+H)/32)
    upper=F(1,4)+beta/32
    assert beta==F(frozen['pooled_book']) and upper==F(frozen['upper'])
    assert upper-F(7,20)==F(32251,34406400)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)

if __name__=='__main__':main()
