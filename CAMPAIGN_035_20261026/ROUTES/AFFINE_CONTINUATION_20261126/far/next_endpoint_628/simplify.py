"""Identify exactly which quarter-refund additions a seven-cell proof needs."""
from fractions import Fraction as F
from functools import partial
import gzip,json,sys,tempfile,warnings
from pathlib import Path
import mode19 as model

H=model.HERE
GLOBAL=("lower_loss","upper_loss","upper_kernel_bin","lower_kernel_bin","paid_refund","paid_high","thin")
LOCAL=("local_quarter","paid_local",*("plane_floor" for _ in range(5)),
       "lower_low","upper_low","lower_high","upper_high","common_total")


def smaller(mat,original,cert,families):
    g,b,blocks,*rest=mat
    ng=len(original[0]);gi=[*range(ng),*(ng+i for i,name in enumerate(GLOBAL) if name in families)]
    assert len(g)==ng+len(GLOBAL)
    gl={i:j for j,i in enumerate(gi)}
    result=[[[gl[i],z] for i,z in cert[0] if i in gl],cert[1]] if cert else None
    bs=[]
    for j,block in enumerate(blocks):
        nl=len(original[2][j]);assert len(block)==nl+len(LOCAL)
        ii=[*range(nl),*(nl+i for i,name in enumerate(LOCAL) if name in families)]
        bs.append(block[ii]);mapping={i:k for k,i in enumerate(ii)}
        if cert:result.append([[mapping[i],z] for i,z in cert[2+j] if i in mapping])
    if cert and len(result)<len(cert):assert len(result)+1==len(cert);result.append(cert[-1])
    return (g[gi],b[gi],bs,*rest),result


def main():
    import hashlib
    with tempfile.TemporaryDirectory(prefix='levine-19-simplify-') as temp:
        model.setup(temp,sys.argv[1] if len(sys.argv)>1 else None)
        import scipy.optimize as opt
        opt.linprog=partial(opt.linprog,options={'threads':1});warnings.filterwarnings('ignore',message='Unrecognized options.*')
        cells=[x for x in json.loads((H/'pilot-results.json').read_bytes()) if x['accepted']]
        template=[{'lower_loss'}, {'local_quarter'}, {'upper_high'},
                  {'lower_loss','upper_high'}, {'lower_loss','local_quarter','upper_high'},
                  set(GLOBAL)|set(LOCAL)]
        report=[]
        for group in template:
            trials=[];ok=True
            for x in cells:
                l,r,p,q=x['l'],x['r'],F(x['p']),F(x['q'])
                orig=model.matrix(l,r,p,q);aug=model.augment(orig,F(l,10000),F(r,10000),p,q)
                raw=(H/'certs'/x['dual']).read_bytes();assert model.pinned.digest(raw)==x['dual_sha']
                cert=json.loads(gzip.decompress(raw))
                small,z=smaller(aug,orig,cert,group)
                ub=model.base.certify(small,z)
                if ub>model.TARGET:
                    z=model.base.discover(small);ub=model.base.certify(small,z)
                trials.append(str(ub));ok &= ub<=model.TARGET
                if ub<=model.TARGET:
                    d=H/'minimal';d.mkdir(exist_ok=True)
                    cdata=gzip.compress(model.pinned.content(z),mtime=0);tag=model.pinned.digest(cdata)
                    (d/(tag+'.json.gz')).write_bytes(cdata);x['selected_dual']=tag
                    x['selected_upper']=str(ub)
                else:break
            print(sorted(group),ok,trials,flush=True)
            report.append(dict(rows=sorted(group),pass_all=ok,exact_trials=trials))
            model.pinned.write_json(H/'simplification.json',report)
            if ok:
                model.pinned.write_json(H/'selected.json',dict(target=str(model.TARGET),families=sorted(group),
                        records=[dict(l=x['l'],r=x['r'],p=x['p'],q=x['q'],width=x['width'],mode=19,
                           upper=x['selected_upper'],dual=x['selected_dual']) for x in cells]))
                break
        else:raise RuntimeError("Could not reconstruct the full successful pilot")


if __name__=='__main__':main()
