"""Recover new-premise rectangles with original or augmented full row systems."""
import argparse
from collections import Counter
import fcntl
from fractions import Fraction as F
from functools import partial
import gzip
import hashlib
import json
from pathlib import Path
import sys,time
import model as m
from scan import atomic,DOMAIN

HERE=m.HERE
METHODS=('archive','matched','kernel','raw-grid','oriented')

def log(*message):print(time.strftime('%T',time.gmtime()),*message,flush=True)
def digest(b):return hashlib.sha256(b).hexdigest()
def fit(cert,system):
    def terms(row,count):return [[j,z] for j,z in row if 0<=j<count]
    local=cert[2:-1]
    return [terms(cert[0],len(system[0])),terms(cert[1],system[0].shape[1]-1),
            *[terms(local[j*len(local)//len(system[2])],len(rows)) for j,rows in enumerate(system[2])],
            terms(cert[-1],len(system[4][1]))]

def shift(cert,bits,other):
    if bits==other:return cert
    return [[[j,round(F(z*2**other,2**bits))] for j,z in row] for row in cert]

def read(file):return json.loads(file.read_bytes())

def build(box,method,mode,width):
    if method in METHODS:return m.matrix(box,method,mode,width)
    import stronger_rows
    l,r,p,q=box
    z=m.matrix(box,'oriented',mode,width)
    if method in ('rooted-window','rich-rooted','cross-rooted'):
        import rooted_window
        tab=rooted_window.augment(z,mode,F(l,10000),F(r,10000),p,q)
        if method!='rooted-window':
            import families
            tab=families.augment(tab,box,mode,width)
        if method=='cross-rooted':
            import cross_local
            tab=cross_local.augment(tab,mode,F(l,10000),F(r,10000),p,q)
        return tab
    return stronger_rows.augment(z,mode,F(l,10000),F(r,10000),p,q,level=('window' if method=='prior-window' else method),previous_ceiling=(method=='prior-window'))

def source_proof(method):
    if method in METHODS or method in ('paid','thin'):return {}
    import stronger_rows
    proof={'supplement':m.sha(stronger_rows.__file__)}
    if method in ('window','window-only','rooted-window','prior-window','rich-rooted','cross-rooted'):
        proof['score_upper']=str(m.STAGE5 if method=='prior-window' else m.TARGET+F(1,10**8))
    if method in ('rooted-window','rich-rooted','cross-rooted'):
        import rooted_window
        proof['rooted']=m.sha(rooted_window.__file__)
    if method in ('rich-rooted','cross-rooted'):
        import families
        proof['rich']=m.sha(families.__file__)
    if method=='cross-rooted':
        import cross_local
        proof['cross_local']=m.sha(cross_local.__file__)
    return proof

def run(a):
    stamp=m.initialize(a.work)
    sys.path[:0]=[str(m.ROUTE/'far/middle_stronger'),str(m.ROUTE/'far/upper_delegated'),str(m.ROUTE/'wings/third')]
    import scipy.optimize, numpy as np
    from scipy.optimize._highspy._core import _Highs,HighsModelStatus
    _Highs.resetGlobalScheduler(True)
    opt=scipy.optimize.linprog
    def one(*args,**kw):
        conf=dict(kw.pop('options',{}) or {});conf['threads']=1
        return opt(*args,options=conf,**kw)
    scipy.optimize.linprog=one
    import master_prices,separable,high_precision,warm_lp
    sys.path.insert(0,str(m.ROUTE/'matched/stronger'))
    import pruned_discovery
    working=m.load('central_working_rows',m.ROUTE/'upper_delegated_cut_range_201/working_lp.py')
    from unittest.mock import patch
    from types import SimpleNamespace
    assert not (set(METHODS)-{'archive','matched','kernel','raw-grid','oriented'})
    prop=HERE/'repairs';prop.mkdir(exist_ok=True)
    payloads=HERE/'duals';payloads.mkdir(exist_ok=True)
    source=sorted((HERE/'scan').glob('*.json'))
    facts=[read(f) for f in source]
    assert all(h['source']==stamp for h in facts)
    old=[read(f) for f in prop.glob('*.json')]
    assert all(h['source']==stamp for h in old)
    verified=[m.decode(h['box']) for h in facts+old if h['accepted']]
    def progress():
        rem=m.missing(DOMAIN,verified);complete=[]
        for l in range(8500,8650):
            if not m.missing((l,l+1,*DOMAIN[2:]),verified):
                if complete and complete[-1][1]==l:complete[-1][1]=l+1
                else:complete.append([l,l+1])
        area=sum(F(b-a,10000)*(v-u) for a,b,u,v in rem)
        report=dict(source=stamp,target=str(m.TARGET),gaps=[m.encoded(z) for z in rem],complete_coefficient_ranges=complete,
                    uncovered_fraction=str(area/F(15,2000)),passed=len(verified),attempts=len(old))
        atomic(HERE/'repair-progress.json',report);return report
    def cert(h):return json.loads(gzip.decompress((payloads/(h['dual_sha']+'.json.gz')).read_bytes()))
    def save(box,mode,width,method,upper,weights,bits,info):
        rec=dict(source=stamp,box=m.encoded(box),mode=mode,width=width,method=method,bits=bits,
                 upper=str(upper),accepted=upper<=m.TARGET,discovery=info,**source_proof(method))
        tag=digest(json.dumps([rec['box'],method,mode,width,a.search],separators=(',',':')).encode())[:24]
        dest=prop/(tag+'.json')
        if dest.exists() and F(read(dest)['upper'])<=upper:return
        blob=gzip.compress(json.dumps(weights,separators=(',',':')).encode(),mtime=0);hs=digest(blob)
        path=payloads/(hs+'.json.gz')
        if not path.exists():path.write_bytes(blob)
        assert m.sha(path)==hs
        rec['dual_sha']=hs;atomic(dest,rec);old.append(rec)
        if rec['accepted']:verified.append(box)
    def key(box):
        a,b,p,q=box;return a,b,p,q
    plan=[]
    if a.box:
        plan=[m.decode([int(a.box[0]),int(a.box[1]),a.box[2],a.box[3]])]
    elif a.plan:
        plan=[m.decode(row) for row in read(a.plan)]
    else:
        gaps=m.missing(DOMAIN,verified)
        # Preserve coherent coefficient bin shape for reusable native profile tables.
        for l,r,p,q in gaps:
            left=l
            while left<r:
                right=min(left+a.mstep,r)
                n=max(1,(q-p+a.pstep-1/F(10**9))//a.pstep)
                n=int(n)
                for j in range(n):plan.append((left,right,p+(q-p)*F(j,n),p+(q-p)*F(j+1,n)))
                left=right
        plan.sort(key=key)
    log('Stage',a.method,'plan',len(plan),'existing',len(verified))
    basis={}
    class Timed(warm_lp.WarmLP):
        def solve(self,objective):
            h=self.highs;h.setOptionValue('time_limit',float(a.seconds))
            h.changeColsCost(len(self.k),self.k,np.asarray(objective,dtype=float));h.run();sol=h.getSolution()
            if h.getModelStatus()!=HighsModelStatus.kOptimal:log('HiGHS',h.getModelStatus(),sol.dual_valid)
            if not sol.dual_valid:return SimpleNamespace(success=False,status=3)
            return SimpleNamespace(success=True,status=0,x=np.asarray(sol.col_value),ineqlin=SimpleNamespace(marginals=np.asarray(sol.row_dual[:self.nineq])))
    def zero(s):return [[] for _ in range(len(s[2])+3)]
    def test(box):
        if not m.missing(box,verified):return
        l,r,p,q=box
        assert 8500<=l<r<=8650 and F(1,2)<=p<q<=1
        mode,width=40,'1/250';method=a.method
        if not a.retry and any(x['box']==m.encoded(box) and x['method']==method and x['discovery'].get('search')==a.search for x in old):return
        mat=build(box,method,mode,width)
        donors=[]
        for i,h in enumerate(m.leaves):
            if h['method']=='paid':continue
            coord=m.decode(h['box']);d,w=m.param(h)
            if d!=mode or F(w)!=F(width):continue
            donors.append((coord,m.donor(h),h['bits']))
        for h in old:
            if h['mode']==mode and h['width']==width:donors.append((m.decode(h['box']),lambda h=h:cert(h),h['bits']))
        def near(item):
            x,y,c,d=item[0];return abs(x+y-l-r)/2500+float(abs(c-p)+abs(d-q))
        ranked=[]
        bits=30;saved=m.base.MULTIPLIER
        try:
            m.base.MULTIPLIER=2**bits
            for _,s,b in sorted(donors,key=near)[:6]:
                if callable(s):s=s()
                u=fit(shift(s,b,bits),mat);ranked.append((m.base.certify(mat,u),u))
            val,c=min(ranked,key=lambda x:x[0]);detail={'fixed':str(val),'search':a.search}
            if val>m.TARGET and a.search in ('local','master','combined','rapid','active'):
                alt=separable.search(mat,c,m.TARGET)
                if alt[0]<val:val,c=alt[:2]
                detail['local']=str(val)
            if val>m.TARGET and a.search in ('master','combined'):
                alt=master_prices.search(mat,c,m.TARGET,rounds=a.rounds,radius=.00075,options={'threads':1})
                if alt and alt[0]<val:val,c=alt[:2]
                detail['master']=str(val)
        finally:m.base.MULTIPLIER=saved
        if val>m.TARGET and a.search=='active':
            import active_groups
            proposed,history=active_groups.search(mat,c,m.TARGET,denominator=2**bits,initial_groups=12,batch=8,rounds=a.rounds,seconds=min(18,a.seconds),cache=basis)
            if proposed and proposed[0]<val:
                val,c,den=proposed;bits=den.bit_length()-1
            detail['active']=history
        if val>m.TARGET and a.search=='rapid':
            # New full-row prices from nearby receipts can narrow the working set materially.
            seeds=[z for _,z in sorted(ranked,key=lambda z:z[0])[:3]]+[c]
            trial,rep=working.search(mat,seeds,high_precision,m.TARGET,rounds=3,seconds=min(12,a.seconds))
            if trial and trial[0]<val:
                val,c,den=trial;bits=den.bit_length()-1
            detail['working']=rep
        if val>m.TARGET and a.search in ('full','combined','rapid','pruned'):
            proposal=mat;ids=None
            if a.search in ('rapid','pruned'):
                proposal,ids,counts=pruned_discovery.prune(mat,propagate=True,dominance=True)
                detail['pruned']=[counts['input'],counts['retained']]
            with patch.object(warm_lp,'WarmLP',Timed),patch.object(m.base,'discover',zero):
                u,ce,den,info=high_precision.solve(proposal,basis,m.TARGET,elastic=a.elastic)
            if ids is not None:ce=pruned_discovery.lift(ce,ids)
            assert m.price(mat,ce,den.bit_length()-1)==u
            if u<val:val,c,bits=u,ce,den.bit_length()-1
            detail['full']=info
        assert m.price(mat,c,bits)==val
        if val<=m.TARGET and bits!=22:
            ce=shift(c,bits,22);val22=m.price(mat,ce,22)
            if val22<=m.TARGET:val,c,bits=val22,ce,22
        save(box,mode,width,method,val,c,bits,detail)
        log('Pass' if val<=m.TARGET else 'Open',m.encoded(box),val,'n',len(verified))
    for i,b in enumerate(plan,1):
        test(b)
        if i%4==0:progress()
        if (HERE/'stop-after-cell').exists():
            log('Stopping at durable boundary');break
        if a.limit and i>=a.limit:break
    log('Result',progress()['complete_coefficient_ranges'])

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--method',default='oriented')
    ap.add_argument('--search',choices=['full','local','master','combined','rapid','pruned','active'],default='full')
    ap.add_argument('--box',nargs=4);ap.add_argument('--plan',type=Path);ap.add_argument('--mstep',type=int,default=25)
    ap.add_argument('--pstep',type=F,default=F(1,64));ap.add_argument('--limit',type=int);ap.add_argument('--seconds',type=int,default=45)
    ap.add_argument('--rounds',type=int,default=5);ap.add_argument('--retry',action='store_true');ap.add_argument('--elastic',action='store_true')
    args=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(args)
