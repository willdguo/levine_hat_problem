"""Expand the two outer density leaves; select a native-plus-one-row proof on [1/2,197/250]."""
from fractions import Fraction as F
from functools import partial
import gzip,json,sys,tempfile,warnings
from pathlib import Path
import mode19 as shared
sys.path.insert(0,str(shared.HERE/'endpoint_bands'))
import verify as proof

def main():
    d=shared.HERE;summary=json.loads((d/'selected.json').read_bytes())
    assert summary['families']==['local_quarter'] and F(summary['target'])==proof.TARGET
    with tempfile.TemporaryDirectory(prefix='levine-endpoint-19-') as temp:
        shared.setup(temp,sys.argv[1] if len(sys.argv)>1 else None)
        import scipy.optimize as opt
        opt.linprog=partial(opt.linprog,options={'threads':1});warnings.filterwarnings('ignore',message='Unrecognized options.*threads')
        ex=Path(shared.refined.__file__).parent
        base,make=proof.build_model(ex,shared.profiles)
        accepted=[];work=[]
        for x in summary['records']:
            p,q=F(x['p']),F(x['q'])
            raw=(d/'minimal'/(x['dual']+'.json.gz')).read_bytes()
            assert shared.pinned.digest(raw)==x['dual'];c=json.loads(gzip.decompress(raw))
            z=base.certify(make(p,q),c)
            assert z==F(x['upper'])<=proof.TARGET
            work.append((p,q,c))
        work.insert(0,(F(1,2),work[0][0],work[0][2]))
        work.append((work[-1][1],F(17,4)-proof.M-4*proof.TARGET,work[-1][2]))
        def assign(p,q,seed,depth):
            mat=make(p,q)
            try:v=base.certify(mat,seed)
            except (AssertionError,IndexError):v=F(2)
            cert=seed
            if v>proof.TARGET:
                cert=base.discover(mat);v=base.certify(mat,cert)
            print('Endpoint price',p,q,v,float(v),flush=True)
            if v<=proof.TARGET:
                accepted.append(dict(p=str(p),q=str(q),upper=str(v),dual=cert));return True
            if depth==3:return False
            mid=(p+q)/2;return assign(p,mid,cert,depth+1) and assign(mid,q,cert,depth+1)
        for p,q,c in work:
            assert assign(p,q,c,0),(p,q)
        packet=dict(pin=proof.PIN,target=str(proof.TARGET),mode=19,width=str(proof.WIDTH),
                    grid=[proof.LEFT,proof.RIGHT,10000],cells=accepted)
        raw=gzip.compress(shared.pinned.content(packet),mtime=0)
        (d/'endpoint_bands'/'certificates.json.gz').write_bytes(raw)
        print('Complete endpoint payload',len(accepted),'numeric leaves',shared.pinned.digest(raw),len(raw),flush=True)

if __name__=='__main__':main()
