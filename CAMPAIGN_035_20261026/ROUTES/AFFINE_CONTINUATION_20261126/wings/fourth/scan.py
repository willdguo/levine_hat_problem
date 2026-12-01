"""Reprice the 309 frozen western leaf witnesses and import the 66 separately repriced roots."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile
import argparse,fcntl,gzip,importlib.util,json,os,pickle,sys,time
HERE=Path(__file__).resolve().parent;CONT=HERE.parents[1];OLD=CONT/'MILESTONE_05_BUILD/low_bands'
sys.path.insert(0,str(HERE.parent/'third'))
import model as prior
T=F(157,250);PREM=F(201,320);PIN=prior.PIN
MAN='efc6b62c3f7dbaf962cc3bb117f593ecb5740eabd4078443ca553f42080b2b6f'
ZIP='0561622f3d2a805b32da7557bb77f6f938073ec9205ccd092076c2e284fd9302'
RANGE=(8650,8775,F(1,2),F(1))
js=prior.admin.jsonbytes;atomic=prior.admin.atomic;sha=prior.admin.sha

def rect(h):return h['l'],h['r'],F(h['p']),F(h['q'])

def identify():
    d=(OLD/'MANIFEST.json').read_bytes();assert sha(d)==MAN;mf=json.loads(d)
    for rel,dig in mf['files'].items():assert sha((OLD/rel).read_bytes())==dig
    assert F(mf['target'])==PREM
    return mf

def setup(work):
    for k in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):os.environ[k]='1'
    exp=prior.admin.verified_experiments(work);sys.path.insert(0,str(exp))
    data=(work/'profiles.pkl').read_bytes();assert sha(data)==prior.PROFILE
    mm=identify();file=OLD/'western_oracle.py';sp=importlib.util.spec_from_file_location('next_western_frozen_oracle',file);o=importlib.util.module_from_spec(sp);sp.loader.exec_module(o);assert o.T==PREM;o.T=T
    with ZipFile(OLD/'western_certificates.zip') as z:book=json.loads(z.read('leaves.json'))
    assert book['oracle']==sha(file.read_bytes()) and len(book['leaves'])==309
    price,cover=o.create(exp,pickle.loads(data),book['rows'])
    return book,price

def fit(prior_cert,system):
    g,b,blocks,tags,(cross,limits),aux=system
    def trunc(v,n):return [[i,w] for i,w in v if 0<=i<n]
    olds=prior_cert[2:-1]
    sizes=[len(g),g.shape[1]-1,*[len(z) for z in blocks],len(limits)]
    parts=[prior_cert[0],prior_cert[1],*[olds[i*len(olds)//len(blocks)] if olds else [] for i in range(len(blocks))],prior_cert[-1]]
    return [trunc(v,n) for v,n in zip(parts,sizes)]

def external():
    out=[];original=CONT/'western_root';src=CONT/'western_next_628/receipts'
    for f in sorted(src.glob('*.json')):
        b=f.read_bytes();h=json.loads(b);old=(original/'receipts'/f.name).read_bytes();intr=json.loads(old)
        assert sha(old)==h['old_receipt_sha256'] and rect(intr)==rect(h) and h['source_dual']==intr['dual_sha'] and F(h['target'])==T
        assert h['passes']==(F(h['upper'])<=T)
        out.append(h)
    return out

def summary(rows):
    ext=external();all_rows=list(rows)+ext
    pos=[h for h in all_rows if h['passes']]
    boxes=[rect(h) for h in pos]
    lo=F(1,2)+4*(T-F(313,500));boxes.append((8650,8775,F(1,2),lo))
    # Unit coefficient slices give the closed staircase beneath the exact sloping paid boundary.
    boxes.extend((l,l+1,F(17,4)-F(l,10000)-4*T,F(1)) for l in range(8650,8775))
    gaps=prior.missing(*RANGE,boxes)
    size=sum((r-l)*(q-p) for l,r,p,q in gaps)/F(125,2)
    res=dict(target=str(T),old_target=str(PREM),frozen_manifest=MAN,local_priced=len(rows),nested_priced=len(ext),total_expected=375,
             passes=sum(h['passes'] for h in rows),nested_passes=sum(h['passes'] for h in ext),passed_methods=Counter(h['method'] for h in pos),
             all_originals_repriced=len(all_rows)==375,complete_geometry=not gaps,uncovered_fraction=str(size),gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps])
    atomic(HERE/'scan-status.json',js(res))
    print(time.strftime('%X'),len(all_rows),'of 375 indexed',len(pos),'passed',len(gaps),'uncovered rectangles',round(float(size)*100,3),'% area',flush=True)
    return res

def execute(work):
    assert __debug__;book,price=setup(work)
    import r26_conditional_verify as base
    for sub in ('receipts','duals'):(HERE/sub).mkdir(exist_ok=True)
    rows=[];order=sorted(enumerate(book['leaves']),key=lambda a:(not a[1]['method'].startswith('analytic'),a[1]['l'],a[1]['r'],a[1].get('mode',0),F(a[1]['p'])))
    with ZipFile(OLD/'western_certificates.zip') as z:
        for i,h in order:
            oldid=sha(js(h));fn=HERE/'receipts'/(oldid+'.json')
            if fn.exists():
                hit=json.loads(fn.read_bytes());assert hit['from_leaf']==i and hit['from_sha']==oldid and F(hit['target'])==T;rows.append(hit);continue
            captured={};original=base.certify
            def fitted(system,cert):
                propose=fit(cert,system);captured['cert']=propose
                return original(system,propose)
            raw=z.read('duals/'+h['dual']+'.json.gz') if 'dual' in h else None
            with patch.object(base,'certify',fitted):upper=price(h,raw)
            out={k:v for k,v in h.items() if k!='dual'};out.update(target=str(T),from_sha=oldid,from_leaf=i,old_bound=h['upper'],upper=str(upper),passes=upper<=T)
            if captured:
                d=gzip.compress(js(captured['cert']),mtime=0);dig=sha(d);path=HERE/'duals'/(dig+'.json.gz')
                if path.exists():assert sha(path.read_bytes())==dig
                else:atomic(path,d)
                out.update(dual_sha=dig,dual=str(path.relative_to(HERE)))
            atomic(fn,js(out));rows.append(out)
            if len(rows)%15==0:summary(rows)
    summary(rows)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,required=True);a=p.parse_args()
    with (HERE/'worker.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);execute(a.work)
