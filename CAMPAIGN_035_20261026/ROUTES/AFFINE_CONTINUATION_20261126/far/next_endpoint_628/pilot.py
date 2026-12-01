"""Single-worker baseline and quarter-refund probe."""
from datetime import datetime,timezone
from fractions import Fraction as F
from functools import partial
import gzip,json,os,sys,tempfile,warnings
from pathlib import Path
import mode19 as model

H=Path(__file__).resolve().parent

def emit(message):
    m=f"{datetime.now(timezone.utc).isoformat(timespec='seconds')} {message}";print(m,flush=True)
    with (H/'pilot.log').open('a') as f:print(m,file=f,flush=True)

def main():
    d=H/'certs';d.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='levine-native19-') as temp:
        model.setup(temp,sys.argv[1] if len(sys.argv)>1 else None)
        import scipy.optimize as opt
        opt.linprog=partial(opt.linprog,options={'threads':1})
        warnings.filterwarnings('ignore',message='Unrecognized options detected.*threads')
        t=model.TARGET;l,r=model.LEFT,model.RIGHT;m,n=F(l,10000),F(r,10000)
        ends=[F(127,250),F(27,50),F(29,50),F(31,50),F(33,50),F(7,10),F(37,50),F(97,125)]
        # Free endpoints are analytic threshold checks.
        assert F(313,500)+(ends[0]-F(1,2))/4==t and F(27,32)-(m+ends[-1])/8==t
        emit(f"Checking native mode-19 START={model.wing.START} END={model.wing.END}, all ten signed physical marks and 902 four-high orbits")
        model.context(l,r,F(1,250))
        emit("Fresh mode-19 physical support replay passed and first kernel context is ready")
        rows=[]
        for p,q in zip(ends,ends[1:]):
            original=model.matrix(l,r,p,q)
            for kind,mat in [('mode19',original),('refund',model.augment(original,m,n,p,q))]:
                cert=model.base.discover(mat);u=model.base.certify(mat,cert)
                label=f"{l}-{r}-{p.numerator}_{p.denominator}-{q.numerator}_{q.denominator}-{kind}"
                raw=gzip.compress(model.pinned.content(cert),mtime=0);dest=d/(label+'.json.gz');dest.write_bytes(raw)
                rec=dict(l=l,r=r,p=str(p),q=str(q),mode=19,width='1/250',kind=kind,upper=str(u),target=str(t),
                         accepted=u<=t,dual=dest.name,dual_sha=model.pinned.digest(raw))
                rows.append(rec)
                model.pinned.write_json(H/'pilot-results.json',rows)
                emit(f"{p}..{q} {kind}: {u} ({float(u):.10f}), {'PASS' if u<=t else 'open'}")
                if u<=t:break
        emit(f"Finished initial proper interval test, {sum(x['accepted'] for x in rows)}/{len(ends)-1} density intervals covered")
if __name__=='__main__':main()
