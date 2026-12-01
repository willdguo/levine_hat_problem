"""Exact native replay and optional refinement for 0.89 <= M <= 0.912."""
from fractions import Fraction as F
from functools import lru_cache, partial
import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import pickle
import sys
import time

HERE = Path(__file__).resolve().parent
CONT = HERE.parents[1]
PIN = '51b697fce5d26401c8dc0ab347434a75cc94a484'
ARCH = 'd811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d'
CACHE = '912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
T = F(1571,2500)

def digest(data):
    return hashlib.sha256(data).hexdigest()

def dump(path,data):
    tmp = path.with_suffix(path.suffix+'.pending')
    with tmp.open('wb') as fp:
        fp.write(data)
        fp.flush()
        os.fsync(fp.fileno())
    tmp.replace(path)

def js(obj):
    return (json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n').encode()

def out(kind, **data):
    row=dict(target=str(T), kind=kind,**data)
    print(time.strftime('%H:%M:%S'),kind,data.get('key',''),data.get('p',''),data.get('q',''),data.get('upper',''),flush=True)
    with (HERE/'receipts.jsonl').open('ab') as fp:
        fp.write(js(row));fp.flush();os.fsync(fp.fileno())

def main(args):
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[var]='1'
    sys.dont_write_bytecode=True
    sys.path.insert(0,str(CONT/'wings'))
    import replay_wings as sources
    exp=sources.checked_sources(args.work)
    sys.path.insert(0,str(exp))
    import numpy as np
    import scipy
    import scipy.optimize as opt
    opt.linprog=partial(opt.linprog,options={'threads':1})
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import r26_refined_dense as refined
    compressed=(exp/'r29_signed_middle_wing.json.gz').read_bytes()
    assert digest(compressed)==ARCH
    olds=json.loads(gzip.decompress(compressed))
    assert len(olds)==182
    native.cover.check_cover([native.cover.rectangle(k) for k in olds],T,8900,9120)
    cache=(args.work/'profiles.pkl').read_bytes()
    assert digest(cache)==CACHE
    raw,marks,outer,conditional,asymmetric=pickle.loads(cache)
    status=HERE/'inputs.json'
    identity=dict(pin=PIN,archive_sha256=ARCH,profile_sha256=CACHE,target=str(T),cover=[8900,9120,182],numpy=np.__version__,scipy=scipy.__version__)
    if status.exists(): assert json.loads(status.read_bytes())==identity
    else: dump(status,js(identity))
    seen={}
    receipts=HERE/'receipts.jsonl'
    if receipts.exists():
        for line in receipts.read_bytes().splitlines():
            x=json.loads(line);assert x['target']==str(T)
            seen[(x['key'],x['p'],x['q'],x['kind'])]=x
    @lru_cache(maxsize=3)
    def prep(l,r,mode,width):
        return refined.prepare(raw,marks,outer,conditional,asymmetric,F(l,10000),F(r,10000),width,mode)
    def go(key,p,q,depth,pass_name):
        l,r,_,_=native.cover.rectangle(key)
        mode,width=olds[key][0]
        assert olds[key][1][0]=='dual'
        prefix=(key,str(p),str(q))
        cut_low=F(1,2)+4*(T-F(313,500))
        cut_high=F(17,4)-F(l,10000)-4*T
        def cut():
            if p<cut_low<q:return cut_low
            if p<cut_high<q:return cut_high
            return (p+q)/2
        def note(kind,upper,**other):
            if (*prefix,kind) not in seen:
                ent=dict(key=key,p=str(p),q=str(q),upper=str(upper),**other)
                out(kind,**ent);seen[(*prefix,kind)]=ent
        for kind in ('thin','paid','native','fresh'):
            if (*prefix,kind) in seen: return True
        thin=F(313,500)+(q-F(1,2))/4
        paid=F(17,16)-(F(l,10000)+p)/4
        if thin<=T or paid<=T:
            bound=min(thin,paid)
            note('thin' if bound==thin else 'paid',max(F(5,8),bound));return True
        if pass_name=='direct' and (*prefix,'native-fail') in seen:return False
        if depth and pass_name!='direct' and (*prefix,'native-fail') in seen:
            mid=cut()
            halves=[go(key,pl,ph,0,'direct') for pl,ph in ((p,mid),(mid,q))]
            if all(halves):return True
        if pass_name=='split' and (*prefix,'native-fail') in seen:
            if not depth:return False
            mid=cut()
            a=go(key,p,mid,depth-1,'split');b=go(key,mid,q,depth-1,'split')
            return a and b
        mode=int(mode);m,n=F(l,10000),F(r,10000)
        def build():
            parts=refined.rows_at(prep(l,r,mode,F(width)),outer,m,n,p,q,T)
            return refined.matrix(parts,m,n,p,q,T)
        system=build()
        if (*prefix,'native-fail') not in seen:
            try:
                bound=base.certify(system,olds[key][1][1])
            except (AssertionError, IndexError):
                assert (p,q)!=native.cover.rectangle(key)[2:]
                bound=F(2)
            if bound<=T:note('native',bound);return True
            note('native-fail',bound)
        if pass_name=='direct':return False
        if pass_name=='split':
            if depth:
                mid=cut()
                a=go(key,p,mid,depth-1,'split');b=go(key,mid,q,depth-1,'split')
                return a and b
            return False
        if (*prefix,'fresh-fail') not in seen and (*prefix,'separable-fail') not in seen:
            # Every fixed inner restriction has expected high count 4p and high
            # deficit equal to the unconditional high deficit. Pay the physical
            # rejection loss on its exterior low mass. Formula in PROOF.md.
            g,rhs,blocks,*rest=system
            row=[base.lower_integer(min(k*z+(4-k)*(1-z)/2-F(5,2) for z in (m,n))) for k in range(5)]
            augmented=[]
            for block in blocks:
                add=np.zeros((1,block.shape[1]),dtype=np.int64);add[0,:5]=row;add[0,15:20]=-base.COEFFICIENT
                augmented.append(np.vstack((block,add)))
            system=(g,rhs,augmented,*rest)
            import separable
            print('Start discovery',mode,key,p,q,flush=True)
            approx=separable.search(system,olds[key][1][1],T)[:2] if mode==36 else None
            if approx is not None:
                bound,cert=approx
                # An infeasible restricted proof is never accepted. Subdivision
                # is cheaper than a full LP on the whole original rectangle.
            else:
                cert=base.discover(system)
                bound=base.certify(system,cert)
            if bound<=T:
                file=digest(js(prefix))[:20]+'.dual.json.gz';bits=gzip.compress(js(cert),mtime=0);dump(HERE/file,bits)
                note('fresh',bound,dual=file,sha256=digest(bits));return True
            note('separable-fail' if approx is not None else 'fresh-fail',bound)
        if depth:
            mid=cut()
            a=go(key,p,mid,depth-1,pass_name);b=go(key,mid,q,depth-1,pass_name)
            return a and b
        return False
    cover={}
    for key in sorted(olds,key=lambda k:(native.cover.rectangle(k)[0:2],str(olds[k][0]),native.cover.rectangle(k)[2:])):
        l,r,p,q=native.cover.rectangle(key)
        cover[key]=go(key,p,q,args.depth,args.action)
    summ=dict(completed=sum(cover.values()),total=len(cover),gaps=[k for k,x in cover.items() if not x],**identity)
    dump(HERE/('summary-'+args.action+'.json'),js(summ));print('SUMMARY',summ['completed'],len(cover),flush=True)

if __name__=='__main__':
    assert __debug__
    pr=argparse.ArgumentParser();pr.add_argument('action',choices=['direct','split','repair']);pr.add_argument('--work',type=Path,required=True);pr.add_argument('--depth',type=int,default=0)
    args=pr.parse_args()
    assert 0<=args.depth<=6
    main(args)
