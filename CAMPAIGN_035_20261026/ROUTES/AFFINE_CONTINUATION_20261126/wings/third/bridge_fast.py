"""Close remaining intermediate gaps by repricing and local density refinement."""
import argparse,fcntl,gzip,json,sys,time
from fractions import Fraction as F
from pathlib import Path
from functools import partial
import model as m,bridge_cover as geom,high_precision,support_master

def run(work,stage,depth):
    m.initialize(work);B=geom.B;assert m.T==geom.T3;m.T=B;m.previous.TARGET=B
    sys.path[:0]=[str(m.HERE.parent/'stronger/rich')]
    from scipy import optimize
    optimize.linprog=partial(optimize.linprog,options={'threads':1})
    import fixed_prices,full_basis,strengthen
    strengthen.init();folder=m.HERE/'bridge'/'extra';folder.mkdir(exist_ok=True);failure=folder/'near';failure.mkdir(exist_ok=True);bases={}
    token=m.admin.sha(m.admin.jsonbytes(dict(inputs=m.ident,bridge=str(B),source=m.admin.sha(Path(__file__).read_bytes()))))
    def matrix(i,l,r,p,q,mode,width,kind):
        if kind in ('extended','oriented','pair'):return strengthen.make(i,l,r,p,q,mode,width,kind)
        return m.system(i,l,r,p,q,kind,mode,width)
    def path(i,l,r,p,q):return folder/(m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q)]))[:24]+'.json')
    def submit(i,l,r,p,q,mode,width,kind,score,cert=None,den=2**22):
        pth=path(i,l,r,p,q);base=folder if score<=B else failure;pth=base/pth.name
        if pth.exists() and F(json.loads(pth.read_text())['upper'])<=score:return
        h=dict(index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=kind,upper=str(score),target=str(B),accepted=score<=B,identity=token,denominator=den)
        if cert is not None:
            enc=gzip.compress(m.admin.jsonbytes(cert),mtime=0);fp=pth.with_suffix('.dual.json.gz');m.admin.atomic(fp,enc);h.update(dual=fp.name,dual_sha=m.admin.sha(enc))
        if kind in ('pair','extended','oriented'):h['extra_shas']=strengthen.hashes
        if kind in ('pair','oriented'):h['pair_sha']=strengthen.pair_hash
        if kind=='oriented':h['orientation_shas']=strengthen.orientation_hashes
        m.admin.atomic(pth,m.admin.jsonbytes(h))
    def numerical(k,i,l,r,p,q,stage):
        h=m.leaves[i];prev=json.loads((m.HERE/k).read_bytes());mode,width=m.parameters(h)
        val,analytic=m.analytic(l,p,q)
        if val<=B:submit(i,l,r,p,q,mode,width,analytic,val);return True
        methods=[h['method'] if h['method'] not in ('thin','paid') else 'archive',prev['method']]
        if stage not in ('direct','split'):methods+=['density','oriented']
        methods=list(dict.fromkeys(hh for hh in methods if hh not in ('thin','paid')))
        seeds=[(m.prior(i),2**22)]
        if prev.get('dual'):
            b=((m.HERE/k).parent/prev['dual']).read_bytes();assert m.admin.sha(b)==prev['dual_sha'];seeds.insert(0,(json.loads(gzip.decompress(b)),prev.get('denominator',2**22)))
        lastbest=None
        for method in methods:
            mat=matrix(i,l,r,p,q,mode,width,method);N=len(mat[2]);cand=[]
            for source,den in seeds:
                sel=[[[j,z] for j,z in source[0] if j<len(mat[0])],[[j,z] for j,z in source[1] if j<mat[0].shape[1]-1]]
                old=source[2:-1]
                sel.extend([[[j,z] for j,z in old[g*len(old)//N] if j<len(mat[2][g])] for g in range(N)]);sel.append([[j,z] for j,z in source[-1] if j<len(mat[4][1])]);cand.append((sel,den))
                u=high_precision.price(mat,sel,den)
                if u<=B:submit(i,l,r,p,q,mode,width,method,u,sel,den);return True
                if lastbest is None or u<lastbest[0]:lastbest=(u,sel,den,method)
            # A low-dimensional rational combination can tighten actual global and link prices.
            output=support_master.combine(mat,cand,B)
            if output:
                u,c,den,_=output
                if u<=B:submit(i,l,r,p,q,mode,width,method,u,c,den);return True
                if u<lastbest[0]:lastbest=(u,c,den,method)
            if stage in ('fixed','full'):
                for s,den in cand:
                    sr=[[[j,round(F(z*2**22,den))] for j,z in part] for part in s]
                    u,c,_=fixed_prices.search(mat,sr,B)
                    if u<=B:submit(i,l,r,p,q,mode,width,method,u,c);return True
                    if u<lastbest[0]:lastbest=(u,c,2**22,method)
            if stage=='full' and method==methods[-1]:
                u,c,den,_=high_precision.solve(mat,bases,B,elastic=False)
                if u<=B:submit(i,l,r,p,q,mode,width,method,u,c,den);return True
                if u<lastbest[0]:lastbest=(u,c,den,method)
        u,c,den,method=lastbest;submit(i,l,r,p,q,mode,width,method,u,c,den);return False
    def go(k,i,l,r,p,q,d):
        if path(i,l,r,p,q).exists():return True
        if numerical(k,i,l,r,p,q,stage):return True
        if d>=depth:return False
        if r-l>1 and r-l>=1000*(q-p):
            mid=(l+r)//2;a=go(k,i,l,mid,p,q,d+1);b=go(k,i,mid,r,p,q,d+1)
        else:
            mid=(p+q)/2;a=go(k,i,l,r,p,mid,d+1);b=go(k,i,l,r,mid,q,d+1)
        return a and b
    begin=geom.snapshot();sources=begin['critical'];sources.sort(key=lambda k:(json.loads((m.HERE/k).read_bytes()).get('mode',0),json.loads((m.HERE/k).read_bytes())['l']))
    for k in sources:
        prev=json.loads((m.HERE/k).read_bytes());i=prev['index'];l,r,p,q=prev['l'],prev['r'],F(prev['p']),F(prev['q']);
        # First try the full source, even if a different existing witness already covers part of it.
        _,_,gaps,_=geom.geometry()
        for a,b,u,v in gaps:
            left,right=max(l,a),min(r,b);low,high=max(p,u),min(q,v)
            if left<right and low<high:go(k,i,left,right,low,high,0)
        meta=geom.snapshot();print(time.strftime('%H:%M:%S'),stage,k,'remaining',len(meta['critical']),flush=True)
        if meta['complete']:break
if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--stage',choices=['direct','split','fixed','full'],default='direct');ap.add_argument('--depth',type=int,default=0);o=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o.work,o.stage,o.depth)
