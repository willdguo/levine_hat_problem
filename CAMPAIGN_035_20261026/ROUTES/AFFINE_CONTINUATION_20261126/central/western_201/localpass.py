"""Focused, one-worker alternate discovery on only the retained closed assignment boxes."""
from fractions import Fraction as F
from pathlib import Path
import argparse,gzip,json,sys,os,time,warnings
import scope as s
m=s.m
OWN='ec44080c574c3fd97103fb0d8d4f16c573d5322f45613beed19fb2daa4a798a5'

def fit(c,mat):
    g,_,bl,_,(_,cs),_=mat
    def keep(a,k):return [(i,z) for i,z in a if 0<=i<k and z]
    local=[keep(x,len(y)) for x,y in zip(c[2:-1],bl)] if len(c)==len(bl)+3 else [[] for _ in bl]
    return [keep(c[0],len(g)),keep(c[1],g.shape[1]-1),*local,keep(c[-1],len(cs))]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--depth',type=int,default=3);ap.add_argument('--indices',nargs='*',type=int)
    a=ap.parse_args();s.initialize(a.work)
    fence=json.loads((s.HERE/'subdelegated_wings.json').read_bytes());assert m.admin.sha((s.HERE/'subdelegated_wings.json').read_bytes())==OWN
    fe=tuple(fence['exclusive_rectangle'][:2])+tuple(F(x) for x in fence['exclusive_rectangle'][2:])
    import scipy.optimize as so
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True);orig=so.linprog
    def single(*args,**kwargs):
        opts=dict(kwargs.pop('options',{}) or {});opts['threads']=1
        return orig(*args,options=opts,**kwargs)
    so.linprog=single;warnings.filterwarnings('ignore',message='Unrecognized options detected.*threads')
    sys.path[:0]=[str(s.CONT/'far/middle_stronger'),str(s.CONT/'far/upper_delegated')]
    import separable,exchange
    donors=[]
    for folder in (s.HERE/'receipts',s.HERE/'near',s.CONT/'far/third_upper_west/receipts',s.WINGS/'window/receipts',
                   s.WINGS/'endgame/receipts',s.WINGS/'endgame-second/receipts',s.WINGS/'near'):
        for fp in sorted(folder.glob('*.json')):
            h=json.loads(fp.read_bytes());h=h.get('candidate',h)
            if h.get('mode') not in (40,41) or not h.get('dual'):continue
            sha=h.get('dual_sha',h.get('sha256',h['dual']))
            files=[folder.parent/h['dual'],folder/h['dual'],folder.parent/'duals'/(h['dual']+'.json.gz')]
            f=next((p for p in files if p.is_file()),None)
            if f is not None:donors.append((h['mode'],F(h.get('width','1/250')),*s.coordinates(h),f,sha,h.get('denominator',2**22),h.get('method','')))
    rows=s.records();gaps=[]
    for i in s.ids:
        if a.indices and i not in a.indices:continue
        l,r,p,q=m.rect(m.leaves[i])
        if p<fe[3] and fe[2]<q:r=min(r,fe[0])
        if r<=l:continue
        gaps+= [(i,*rect,0) for rect in m.missing(l,r,p,q,[s.coordinates(h) for src,h in rows])]
    print('GAPS',gaps,flush=True)
    def process(i,l,r,p,q,depth):
        assert not(max(l,fe[0])<min(r,fe[1]) and max(p,fe[2])<min(q,fe[3]))
        mode,width=m.parameters(m.leaves[i]);parents={};kind='common-window'
        mat=s.matrix(i,l,r,p,q,kind,mode,width,parents)
        prior=[(m.prior(i),2**22)]
        dist=lambda v:abs(l+r-v[2]-v[3])/2500+float(abs(p-v[4])+abs(q-v[5]))
        near=sorted([v for v in donors if mode==v[0] and F(width)==v[1]],key=dist)
        more=[v for v in near if v[-1]=='common-window' and 'near' not in v[6].parts][:3]
        used=set()
        for v in [*near[:4],*more]:
            if v[6] in used:continue
            used.add(v[6]);raw=v[6].read_bytes();assert m.admin.sha(raw)==v[7],v[6]
            prior.append((json.loads(gzip.decompress(raw)),v[8]))
        seeds=[(fit(c,mat),den) for c,den in prior]
        first=sorted([(s.hp.price(mat,c,den),j) for j,(c,den) in enumerate(seeds)])
        best=(first[0][0],*seeds[first[0][1]])
        if best[0]>m.T:
            for _,j in first[:2]:
                c,den=seeds[j]
                if den!=2**22:c=[[[k,round(F(z*2**22,den))] for k,z in v] for v in c]
                val,z,_=separable.search(mat,c,m.T)
                if val<best[0]:best=val,z,2**22
                if best[0]<=m.T:break
        tag=m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),kind,mode,width,'exchange-v1']))[:24]
        miss=s.HERE/'exchange-misses'/f'{tag}.json';miss.parent.mkdir(exist_ok=True)
        if best[0]>m.T and not miss.exists():
            def progress(step,rowsn,new,ub,slack,score):
                print('exchange',i,l,r,p,q,step,rowsn,new,ub,slack,score,flush=True)
            trial=exchange.generate(mat,[best[1],*[x[0] for x in seeds]],s.hp.price,m.T,iterations=20,seconds=36,log=progress)
            if trial is not None and trial[0]<best[0]:best=trial
        u,cert,den=best;assert s.hp.price(mat,cert,den)==u
        if u<=m.T:
            for stage,sub in parents.items():
                if stage==kind:continue
                c=fit(cert,sub);z=s.hp.price(sub,c,den)
                if z<=m.T:kind,u,cert=stage,z,c;break
            s.publish(rows,i,l,r,p,q,kind,mode,width,u,cert,den)
            h=rows[-1][1];donors.append((mode,F(width),l,r,p,q,s.HERE/h['dual'],h['dual_sha'],den,kind))
            print('PASS',i,l,r,p,q,kind,u,s.snap(rows)['uncovered_fraction'],flush=True);return []
        if not miss.exists():m.admin.atomic(miss,m.admin.jsonbytes(dict(i=i,l=l,r=r,p=str(p),q=str(q),upper=str(u),denominator=den)))
        print('OPEN',i,l,r,p,q,float(u),flush=True)
        if depth>=a.depth:return []
        if depth%2==0 and r-l>=2:
            mid=(l+r)//2;sub=[(l,mid,p,q),(mid,r,p,q)]
        else:
            mid=(p+q)/2;sub=[(l,r,p,mid),(l,r,mid,q)]
        return [(i,*z,depth+1) for z in sub]
    while gaps:
        nxt=[]
        for i,l,r,p,q,depth in gaps:
            if m.missing(l,r,p,q,[s.coordinates(h) for src,h in rows]):nxt+=process(i,l,r,p,q,depth)
        gaps=nxt
    print('END',s.snap(rows),flush=True)
if __name__=='__main__':main()
