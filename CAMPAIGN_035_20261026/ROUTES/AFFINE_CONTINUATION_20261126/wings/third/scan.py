"""Price the sealed 847 prior witnesses again at S>201/320."""
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
import argparse,fcntl,json,time
import model as m

def scan(work):
    m.initialize(work);folder=m.HERE/'scan';folder.mkdir(exist_ok=True);ih=m.admin.sha(m.admin.jsonbytes(m.ident));seen={}
    def store(i,kind,val):
        h=m.leaves[i];l,r,p,q=m.rect(h);o=dict(index=i,key=h['key'],l=l,r=r,p=str(p),q=str(q),source_method=h['method'],method=kind,upper=str(val) if val is not None else None,accepted=val is not None and val<=m.T,identity=ih)
        if h.get('dual') and kind not in ('paid','thin'):o['source_dual']=h['dual']
        m.admin.atomic(folder/f'{i:03d}.json',m.admin.jsonbytes(o));seen[i]=o
    for i,h in enumerate(m.leaves):
        path=folder/f'{i:03d}.json'
        if path.exists():
            o=json.loads(path.read_bytes());assert o['index']==i and o['identity']==ih and o['key']==h['key'];seen[i]=o;continue
        l,r,p,q=m.rect(h);val,kind=m.analytic(l,p,q)
        if val<=m.T:store(i,kind,val)
    def report():
        proven={i for i,h in seen.items() if h['accepted']};cols=[m.rect(m.leaves[i]) for i in proven];holes=m.missing(8650,8900,F(1,2),F(1),cols)
        o=dict(target=str(m.T),replayed=len(seen),accepted=len(proven),total=len(m.leaves),counts=Counter(seen[i]['method'] for i in proven),gap_area=str(sum((b-a)*(v-u) for a,b,u,v in holes)/125),gaps=[[a,b,str(u),str(v)] for a,b,u,v in holes],pending_indices=[i for i in range(len(m.leaves)) if i not in proven],identity=ih)
        m.admin.atomic(m.HERE/'scan-status.json',m.admin.jsonbytes(o));print(time.strftime('%H:%M:%S'),len(seen),'checked',len(proven),'accepted',len(holes),'remaining strips',flush=True)
    report()
    order=sorted((i for i in range(len(m.leaves)) if i not in seen),key=lambda i:(m.rect(m.leaves[i])[:2],m.parameters(m.leaves[i]),m.rect(m.leaves[i])[2:]))
    for j,i in enumerate(order):
        h=m.leaves[i];l,r,p,q=m.rect(h);kind=h['method'];kind='archive' if kind in ('paid','thin') else kind
        mat=m.system(i,l,r,p,q,kind);cert=m.prior(i)
        try:upper=m.base.certify(mat,cert)
        except (IndexError,AssertionError):upper=None
        store(i,kind,upper)
        if j%10==0 or j+1==len(order):report()
    if all(h['accepted'] for h in seen.values()):m.native.cover.check_cover([m.rect(h) for h in m.leaves],m.T,8650,8900,allow_overlaps=True)

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);a=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);scan(a.work)
