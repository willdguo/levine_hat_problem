"""Single-worker exact scan of all M05 accepted leaves at the lower 157/250 premise."""
from fractions import Fraction as F
from collections import Counter
from datetime import datetime,timezone
import gzip,json,os,sys,tempfile
from pathlib import Path
import model as m

H=m.HERE
def log(s):
    line=datetime.now(timezone.utc).isoformat(timespec='seconds')+' '+s
    print(line,flush=True)
    with (H/'progress.log').open('a') as f:print(line,file=f,flush=True)

def rid(b,i):return H/'baseline'/f'{b}-{i:03}.json'

def main():
    with tempfile.TemporaryDirectory(prefix='levine-628-original-') as temp:
        m.setup(temp,sys.argv[1] if len(sys.argv)>1 else None)
        for b,L,R in (('far',9120,9500),('middle',8900,9120)):
            roots=m.packed['leaves'][b];m.geometry.check_cover([m.box(h) for h in roots],m.T,L,R,allow_overlaps=True)
            ordered=sorted(enumerate(roots),key=lambda kv:(m.box(kv[1])[:2],m.params(b,kv[1]),m.box(kv[1])[2:]))
            stats=Counter()
            for j,(i,h) in enumerate(ordered,1):
                f=rid(b,i);l,r,p,q=m.box(h);a,z=m.cuts(l,r,p,q)
                ident=dict(index=i,band=b,root=h['key'],method=h['method'],l=l,r=r,p=str(p),q=str(q),target=str(m.T),
                           model=m.digest(Path(m.__file__).read_bytes()),prior='4a3ddd766b35607994fc4ecf8e677b2ee46e27bd8192a14d7f5ae3b9d44766ad')
                if f.exists():
                    row=json.loads(f.read_bytes());assert all(row[k]==v for k,v in ident.items());stats[row['status']]+=1;continue
                row=dict(**ident,a=str(a),b=str(z))
                safe,kind=m.analytic(l,r,p,q)
                if safe<=m.T:row.update(status=kind,upper=str(safe))
                else:
                    assert a<z
                    mat=m.program(b,h,a,z)
                    try:u=m.base.certify(mat,m.candidate(b,h))
                    except (IndexError,AssertionError):u=None
                    row.update(status='prior' if u is not None and u<=m.T else 'pending',upper=str(u) if u is not None else None)
                m.atomic(f,row);stats[row['status']]+=1
                if j%80==0:log(f'{b} {j}/{len(roots)} {dict(stats)}')
            log(f'{b} original new-premise result {dict(stats)}')
        log('All old roots have independent domain and score checks.')
if __name__=='__main__':main()
