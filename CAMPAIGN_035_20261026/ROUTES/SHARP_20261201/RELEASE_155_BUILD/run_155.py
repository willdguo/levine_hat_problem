"""Verify the boundary catalogue, the joint physical overlap census and the endpoint."""
from fractions import Fraction as F
from pathlib import Path
import json, os, subprocess, sys, tempfile
import scan

BASE=Path(__file__).resolve().parent

def main():
    if not __debug__:raise RuntimeError('Enable Python assertions')
    if sys.platform=='darwin' and Path('/usr/bin/c++').is_file():os.environ['PATH']='/usr/bin:'+os.environ.get('PATH','')
    args=sys.argv[1:]
    if len(args)==2 and args[0]=='--existing':
        summary=scan.run(Path(args[1]).resolve(),verify_output=True)
    else:
        assert not args
        with tempfile.TemporaryDirectory(prefix='levine-boundary-') as work:
            summary=scan.run(Path(work))
    assert json.loads(json.dumps(summary))==json.loads((BASE/'expected.json').read_bytes())
    returned=subprocess.check_output([sys.executable,'-B',str(BASE/'book_overlap_exhaust.py')])
    assert json.loads(returned)==json.loads((BASE/'book_expected.json').read_bytes())
    import constants
    ell=F(155,48);C=F(727,224);L=F(1447,448);d=C-L;H=L-ell
    assert scan.L==ell and H==F(1,1344) and d==F(1,64)
    assert F(7,4)*(C-ell)==F(11,384) and F(7,2)*d==F(7,128)
    assert 8*(F(1,2)-3*(F(13,4)-ell)/2)>F(13,4)
    assert C-ell<F(1,28) and 16*(C-ell)/3<F(1,6)
    assert 1-56*d==F(1,8) and 1-14*d==F(25,32)
    assert 16*H<=d+H and F(96,25)*H<=d+H
    x=F(13,4)-ell
    beta=ell+(C-ell)/32
    assert max(ell+x/128,ell+x/64,ell+3*x/128,ell+2*x/2048)<=beta
    upper=F(1,4)+beta/32
    assert beta==F(69451,21504) and upper==F(241483,688128) and upper-F(7,20)==F(3191,3440640)
    print('Full replay passed. Probability upper',upper,'gap',upper-F(7,20),flush=True)

if __name__=='__main__':main()
