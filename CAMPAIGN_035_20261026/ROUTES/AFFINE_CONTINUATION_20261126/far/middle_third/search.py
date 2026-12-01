"""Repair residual rectangles using the full physical and count LP."""
import argparse
from fractions import Fraction as F
import gzip
import json
import os
from pathlib import Path
import sys
import time

sys.dont_write_bytecode=True
import model as m


def search(work, depth, max_coefficient_width, max_density_width, upgrade, fast_only, extended, oriented):
    m.setup(work)
    prior=[json.loads(line) for line in (m.HERE/'baseline.jsonl').read_bytes().splitlines()]
    assert len(prior)==244 and {row['row'] for row in prior}==set(range(244))
    sys.path.insert(0,str(m.HERE.parent/'upper_delegated'))
    from scipy import optimize
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    original_linprog=optimize.linprog
    def one_thread_linprog(*args,**kwargs):
        options=dict(kwargs.pop('options',{}) or {})
        options['threads']=1
        return original_linprog(*args,options=options,**kwargs)
    optimize.linprog=one_thread_linprog
    import full_farkas
    sys.path.insert(0,str(m.PREVIOUS))
    import separable
    import numpy as np
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus
    cache={}
    basis_dir=work/'levine-middle-third-bases'
    basis_dir.mkdir(exist_ok=True)
    donors=[]
    for row in m.old:
        kind,cert=m.previous(row)
        if cert is not None:
            mode=m.original[row['key']][0][0]
            donors.append((mode,row['l'],row['r'],F(row['p']),F(row['q']),cert))
    for file in (m.HERE/'receipts').glob('*.json'):
        h=json.loads(file.read_bytes())
        if h['method']=='custom':
            data=(m.HERE/'duals'/h['dual']).read_bytes()
            assert m.digest(data)==h['dual_sha256']
            donors.append((h['mode'],h['l'],h['r'],F(h['p']),F(h['q']),json.loads(gzip.decompress(data))))
    attempts=m.HERE/'attempts.jsonl'
    tried=set()
    if attempts.exists():
        for line in attempts.read_bytes().splitlines():
            a=json.loads(line)
            assert a['target']==str(m.TARGET)
            sig=tuple(a['geometry'])
            if len(sig)==8:sig=(*sig,'full')
            if F(a['upper'])>m.TARGET:
                diag=a.get('diagnostics',{})
                if diag.get('elastic') is True and 'ray_scale' not in diag and not diag.get('archive_fallback'):
                    continue
                tried.add(sig)
            else:
                key,l,r,pp,qq=sig[:5]
                receipt=m.HERE/'receipts'/(m.digest(m.content([key,l,r,pp,qq]))[:24]+'.json')
                if receipt.exists():tried.add(sig)
    low_cut=F(1,2)+4*(m.TARGET-F(313,500))
    for key, gaps in m.gaps().items():
        for l,r,p,q in gaps:
            low=min(q,low_cut)
            if p<low:
                bound,kind=m.analytic(l,p,low)
                m.persist(key,l,r,p,low,kind,bound)
            high=max(p,F(17,4)-F(l,10000)-4*m.TARGET)
            if high<q:
                bound,kind=m.analytic(l,high,q)
                m.persist(key,l,r,high,q,kind,bound)
    status=m.snapshot()
    print('After analytic cuts',status['fully_covered'],status['originals'],flush=True)

    def full(key,l,r,p,q,mode,width):
        which='oriented' if oriented else 'extended' if extended else 'enhanced'
        sig=(key,l,r,str(p),str(q),mode,width,which,'prices' if fast_only else 'full')
        if sig in tried:
            return False
        m0=m.make(key,l,r,p,q,which,mode,width)
        def distance(d):
            return abs(l+r-d[1]-d[2])/1000+float(abs(p-d[3])+abs(q-d[4]))
        near=sorted((v for v in donors if v[0]==mode),key=distance)
        candidates=[v[-1] for v in near[:3]]+[m.original[key][1][1]]
        if not fast_only and (*sig[:-1],'prices') in tried:candidates=[]
        best=None; info={'method':'fixed prices'}
        unique=set()
        for seed in candidates:
            curve=(tuple(map(tuple,seed[1])),tuple(map(tuple,seed[-1])))
            if curve in unique:continue
            unique.add(curve)
            gs=[(i,z) for i,z in seed[0] if i<len(m0[0])]
            vs=[(i,z) for i,z in seed[1] if i<m0[0].shape[1]-1]
            cs=[(i,z) for i,z in seed[-1] if i<len(m0[4][1])]
            bs=([[entry for entry in part if entry[0]<len(block)] for part,block in zip(seed[2:-1],m0[2])]
                if len(seed)==3+len(m0[2]) else [[] for _ in m0[2]])
            skeleton=[gs,vs,*bs,cs]
            upper=m.base.certify(m0,skeleton)
            if upper<=m.TARGET:
                best=(upper,skeleton);break
            upper,priced,_=separable.search(m0,skeleton,m.TARGET)
            if best is None or upper<best[0]:best=upper,priced
            if upper<=m.TARGET:break
        bound,cert=best if best is not None else (F(5),None)
        if bound>m.TARGET and not fast_only:
            nrow=len(m0[0])+sum(len(z) for z in m0[2])+len(m0[4][1])
            ncol=m0[0].shape[1]+sum(z.shape[1] for z in m0[2]);eq=m0[0].shape[1]-1
            shape=(nrow,ncol),(eq,ncol)
            pattern=f'{mode}-{nrow}-{ncol}-{eq}-'
            def index(path):
                return tuple(map(int,path.stem[len(pattern):].split('-')))
            idx_m=(l+r)//2;idx_p=round(float(p+q)*512)
            pool=list(basis_dir.glob(pattern+'*.npz'))
            if pool:
                close=min(pool,key=lambda x:abs(index(x)[0]-idx_m)/1000+abs(index(x)[1]-idx_p)/512)
                content=np.load(close)
                hb=HighsBasis();hb.row_status=[HighsBasisStatus(int(i)) for i in content['row']]
                hb.col_status=[HighsBasisStatus(int(i)) for i in content['col']];hb.valid=True
                cache[shape]=hb
            print('Full',time.strftime('%H:%M:%S'),sig,flush=True)
            computed,proposal,info=full_farkas.discover(m0,cache,m.TARGET)
            if cert is None or computed<bound:bound,cert=computed,proposal
            if shape in cache:
                hb=cache[shape];bp=basis_dir/(pattern+f'{idx_m}-{idx_p}.npz')
                np.savez_compressed(bp,row=np.array(list(map(int,hb.row_status)),dtype='int8'),col=np.array(list(map(int,hb.col_status)),dtype='int8'))
        assert m.base.certify(m0,cert)==bound
        row=dict(geometry=sig,target=str(m.TARGET),upper=str(bound),diagnostics=info)
        with attempts.open('ab') as fp:
            fp.write(m.content(row));fp.flush();os.fsync(fp.fileno())
        tried.add(sig)
        if bound>m.TARGET:
            print('Unresolved',time.strftime('%H:%M:%S'),sig,bound,info,flush=True)
            return False
        compressed=gzip.compress(m.content(cert),mtime=0)
        digest=m.digest(compressed)
        path=m.HERE/'duals'/(digest+'.json.gz')
        if path.exists():
            assert m.digest(path.read_bytes())==digest
        else:
            m.put(path,compressed)
        m.persist(key,l,r,p,q,'custom',bound,model=which,mode=mode,width=width,
                  dual=path.name,dual_sha256=digest)
        donors.append((mode,l,r,p,q,cert))
        print('Accepted',time.strftime('%H:%M:%S'),sig,bound,info,flush=True)
        return True

    def visit(key,l,r,p,q,level):
        mode,width=m.original[key][0]
        if full(key,l,r,p,q,mode,width):
            return True
        if upgrade and mode==25 and full(key,l,r,p,q,36,'1/250'):
            return True
        if not level:
            return False
        if (r-l>=8 and q-p<=F(1,64)) or (r-l>=2 and q-p<=F(1,512)):
            c=(l+r)//2
            left=visit(key,l,c,p,q,level-1)
            right=visit(key,c,r,p,q,level-1)
        else:
            c=(p+q)/2
            left=visit(key,l,r,p,c,level-1)
            right=visit(key,l,r,c,q,level-1)
        return left and right

    candidates=[(key,*box) for key,gaps in m.gaps().items() for box in gaps]
    candidates.sort(key=lambda c:(c[1],c[2],m.original[c[0]][0],c[3],c[4]))
    for key,l,r,p,q in candidates:
        n=(r-l+max_coefficient_width-1)//max_coefficient_width if max_coefficient_width else 1
        count=(q-p)*max_density_width
        d=max(1,-(-count.numerator//count.denominator))
        coeffs=[l+(r-l)*i//n for i in range(n+1)]
        densities=[p+(q-p)*i/d for i in range(d+1)]
        for a,b in zip(coeffs,coeffs[1:]):
            for lo,hi in zip(densities,densities[1:]):
                visit(key,a,b,lo,hi,depth)
        status=m.snapshot()
    print('Search completed',status['fully_covered'],'of',status['originals'],flush=True)

if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser()
    ap.add_argument('--work',type=Path,required=True);ap.add_argument('--depth',type=int,default=0)
    ap.add_argument('--grid',type=int,default=0);ap.add_argument('--density-grid',type=int,default=0)
    ap.add_argument('--upgrade',action='store_true');ap.add_argument('--fast-only',action='store_true');ap.add_argument('--extended',action='store_true');ap.add_argument('--oriented',action='store_true')
    args=ap.parse_args()
    assert args.depth>=0 and args.grid>=0 and args.density_grid>=0
    search(args.work,args.depth,args.grid,args.density_grid,args.upgrade,args.fast_only,args.extended,args.oriented)
