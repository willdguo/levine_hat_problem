"""Test every frozen native M05 western witness after replacing both undocumented caps."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile
import argparse,fcntl,gzip,importlib.util,json,pickle,sys,time
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'fourth'))
import scan as s
import safe_sampler
T=s.PREM;OUT=s.OLD

def prepare(work):
    s.identify();ex=s.prior.admin.verified_experiments(work);sys.path.insert(0,str(ex));data=(work/'profiles.pkl').read_bytes()
    assert s.sha(data)==s.prior.PROFILE
    name=OUT/'western_oracle.py';sp=importlib.util.spec_from_file_location('western_safe_201_oracle',name);o=importlib.util.module_from_spec(sp);sp.loader.exec_module(o);assert o.T==T
    with ZipFile(OUT/'western_certificates.zip') as z:
        book=json.loads(z.read('leaves.json'));rows=[];raws={}
        for h in book['leaves']:
            x=dict(h);rows.append(x)
            if x.get('dual') and x['dual'] not in raws:raws[x['dual']]=z.read('duals/'+x['dual']+'.json.gz')
    nested=json.loads(gzip.decompress((OUT/'western_root/certificates.json.gz').read_bytes()))
    for h in nested['leaves']:
        cert=[nested['parts'][i] for i in h['parts']];raw=gzip.compress(s.js(cert),mtime=0);dig=s.sha(raw)
        row={k:h[k] for k in ('l','r','p','q','method','key','mode','width','upper','denominator')};row['dual']=dig;rows.append(row);raws[dig]=raw
    assert len(rows)==375
    price,cover=o.create(ex,pickle.loads(data),book['rows'])
    return rows,raws,price

def report(checked):
    good=[h for h in checked if h['passed']];gaps=s.prior.missing(*s.RANGE,[s.rect(h['candidate']) for h in good])
    size=sum((r-l)*(q-p) for l,r,p,q in gaps)/F(125,2)
    doc=dict(target=str(T),manifest=s.MAN,sampler=s.sha((HERE/'safe_sampler.py').read_bytes()),checked=len(checked),passes=len(good),by_mode=dict(Counter(str(h['candidate'].get('mode')) for h in good)),gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps],gap_fraction=str(size),complete=not gaps)
    s.atomic(HERE/'reprice-status.json',s.js(doc));print(time.strftime('%X'),len(checked),'of 375',len(good),'passed',float(size),'area open',flush=True)

def run(o):
    rows,raws,price=prepare(o.work)
    import r27_superhigh_sampler as sampler
    fresh=safe_sampler.replacement(sampler)
    fd=HERE/'receipts';fd.mkdir(exist_ok=True);checked=[]
    def order(i):
        h=rows[i];mode=h.get('mode',0)
        return (mode in (40,41),not h.get('direct_box'),h['l'],h['r'],mode,F(h['p']))
    with patch.object(sampler,'augment',fresh):
        for i in sorted(range(len(rows)),key=order):
            h=rows[i];ident=s.sha(s.js(h));f=fd/(ident+'.json')
            if f.exists():rec=json.loads(f.read_bytes());assert h==rec['candidate'] and rec['index']==i
            else:
                data=raws.get(h.get('dual'));upper=price(h,data);rec=dict(target=str(T),index=i,candidate=h,old_upper=h['upper'],upper=str(upper),passed=upper<=T,verifier=s.sha((HERE/'safe_sampler.py').read_bytes()))
                s.atomic(f,s.js(rec))
            checked.append(rec)
            if len(checked)%15==0:report(checked)
    report(checked)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,required=True);o=p.parse_args()
    with (HERE/'proof.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o)
