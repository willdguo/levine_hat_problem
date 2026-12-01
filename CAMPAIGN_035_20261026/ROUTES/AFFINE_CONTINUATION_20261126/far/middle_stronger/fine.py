"""Refine coefficient intervals for the uncovered density subintervals."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache, partial
import gzip
import json
import os
from pathlib import Path
import pickle
import sys
import time
sys.dont_write_bytecode = True
import replay as run

def make(system,base,np,m,n):
    g,rhs,blocks,*rest=system
    row=np.zeros((1,g.shape[1]),dtype=np.int64)
    for k in range(5):row[0,k]=base.lower_integer(-F(k,16))
    row[0,20]=base.COEFFICIENT
    # The high-density thinning bound is unconditional at this physical M.
    g=np.vstack((g,row));rhs=np.r_[rhs,base.upper_integer(F(501,1000))]
    new=[]
    for block in blocks:
        paid=np.zeros((1,block.shape[1]),dtype=np.int64)
        for k in range(5):
            paid[0,k]=base.lower_integer(min(k*u+(4-k)*(1-u)/2-F(5,2) for u in (m,n)))
            paid[0,15+k]=-base.COEFFICIENT
        new.append(np.vstack((block,paid)))
    return (g,rhs,new,*rest)

def init(work):
    assert __debug__
    sys.dont_write_bytecode=True
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[var]='1'
    sys.path.insert(0,str(run.CONT/'wings'))
    import replay_wings as sources
    exp=sources.checked_sources(work)
    sys.path.insert(0,str(exp))
    import numpy as np
    from scipy import optimize
    optimize.linprog=partial(optimize.linprog,options={'threads':1})
    import r26_refined_dense as refined
    import r26_conditional_verify as base
    import r26_adaptive_dense as native
    import separable
    ar=(exp/'r29_signed_middle_wing.json.gz').read_bytes();assert run.digest(ar)==run.ARCH
    arch=json.loads(gzip.decompress(ar));native.cover.check_cover([native.cover.rectangle(k) for k in arch],run.T,8900,9120)
    dat=(work/'profiles.pkl').read_bytes();assert run.digest(dat)==run.CACHE
    profiles=pickle.loads(dat)
    return np,refined,base,native,separable,arch,profiles

def scan_archive(arch,native):
    votes={key:[] for key in arch}
    rec=[json.loads(x) for x in (run.HERE/'receipts.jsonl').read_bytes().splitlines()]
    for row in rec:
        if row['kind'] in ('paid','thin','native','fresh'):
            assert F(row['upper'])<=run.T and row['target']==str(run.T)
            votes[row['key']].append((F(row['p']),F(row['q']),row))
    gaps=[]
    for key,cells in votes.items():
        l,r,p,q=native.cover.rectangle(key)
        x=p
        for lo,hi,_ in sorted(cells,key=lambda v:v[:2]):
            if lo>x:gaps.append((key,l,r,x,lo))
            x=max(x,hi)
        if x<q:gaps.append((key,l,r,x,q))
    return gaps, votes

def main(args):
    np,refined,base,native,sep,arch,profiles=init(args.work)
    gaps,votes=scan_archive(arch,native)
    @lru_cache(maxsize=4)
    def context(l,r,detail,width):
        return refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    def mat(key,l,r,p,q):
        detail,width=arch[key][0];m,n=F(l,10000),F(r,10000)
        parts=refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,run.T)
        return make(refined.matrix(parts,m,n,p,q,run.T),base,np,m,n)
    folder=run.HERE/'fine';folder.mkdir(exist_ok=True)
    fine_log=folder/'receipts.jsonl'
    seen={};allrows=[]
    if fine_log.exists():
        for line in fine_log.read_bytes().splitlines():
            z=json.loads(line);sig=(z['key'],z['l'],z['r'],F(z['p']),F(z['q']))
            assert z['target']==str(run.T);seen[sig]=z;allrows.append(z)
    def store(sig,bound,cert,model='thin-paid'):
        key,l,r,p,q=sig; row=dict(key=key,l=l,r=r,p=str(p),q=str(q),upper=str(bound),target=str(run.T),ok=bound<=run.T,model=model)
        if cert is not None and bound<=run.T:
            file=run.digest(run.js(list(map(str,sig))))[:20]+'.json.gz'
            bits=gzip.compress(run.js(cert),mtime=0);run.dump(folder/file,bits);row.update(dual=file,sha256=run.digest(bits))
        with fine_log.open('ab') as fp:
            fp.write(run.js(row));fp.flush();os.fsync(fp.fileno())
        seen[sig]=row
        print('fine',time.strftime('%H:%M:%S'),sig,bound,row['ok'],flush=True)
    def test(key,l,r,p,q,depth):
        sig=(key,l,r,p,q)
        if sig in seen and seen[sig]['ok']:return True
        prior=seen.get(sig)
        if prior is None or (args.optimized and depth==0 and prior.get('model','thin-paid')!='matched-optimized'):

            # Try the archived equality and cross prices from this root and from
            # a nearby accepted root carrying the same structural detail.
            sys0=mat(key,l,r,p,q)
            detail=arch[key][0][0]
            model='thin-paid'
            if args.optimized and detail==36:
                sys.path.insert(0,str(run.CONT/'matched'))
                import matched_rows
                sys0=matched_rows.augment_native(sys0,detail,F(l,10000),F(r,10000),p,q,run.T)
                model='matched-optimized'

            def compatible(cert):
                if len(cert[1]) and max(i for i,_ in cert[1])>=sys0[0].shape[1]-1:return False
                return True
            src=[arch[key][1][1]]
            candidates=[]
            for nk,records in votes.items():
                if arch[nk][0][0]!=detail:continue
                nl,nr,_,_=native.cover.rectangle(nk)
                for a,b,z in records:
                    if z['kind'] not in ('native','fresh'):continue
                    distance=F(abs(l+r-nl-nr),2000)+abs(p+q-a-b)
                    candidates.append((distance,nk,a,b,z))
            for _,nk,a,b,z in sorted(candidates,key=lambda x:x[:4])[:3]:
                if z['kind']=='native':src.append(arch[nk][1][1])
                else:src.append(json.loads(gzip.decompress((run.HERE/z['dual']).read_bytes())))
            best_bound=F(4);best_cert=None
            for prior in src:
                if not compatible(prior):continue
                skeleton=[[],prior[1],*[[] for block in sys0[2]],prior[-1]]
                bound,cert,_=sep.search(sys0,skeleton,run.T)
                if bound<best_bound:best_bound,best_cert=bound,cert
                if bound<=run.T:break
            if best_bound>run.T and detail==25:
                cert=base.discover(sys0);bound=base.certify(sys0,cert)
                if bound<best_bound:best_bound,best_cert=bound,cert
            if args.optimized and best_bound>run.T and detail==36 and depth==0:
                import master_prices
                priceseed=best_cert
                if priceseed is not None:
                    print('Master',sig,'start',best_bound,flush=True)
                    added=list(range(len(sys0[4][1])-36,len(sys0[4][1]),4))
                    opt=master_prices.search(sys0,priceseed,run.T,rounds=args.rounds,extra_cross_ids=added)
                    if opt is not None and opt[0]<best_bound:best_bound,best_cert=opt[:2]
            store(sig,best_bound,best_cert,model)
            if best_bound<=run.T:return True
        if not depth:return False
        if args.axis=='coefficient' and r-l>3 and (depth>=2 or r-l>8):
            c=(l+r)//2;a=test(key,l,c,p,q,depth-1);b=test(key,c,r,p,q,depth-1)
        else:
            c=(p+q)/2;a=test(key,l,r,p,c,depth-1);b=test(key,l,r,c,q,depth-1)
        return a and b
    covered=[]
    for key,l,r,p,q in gaps:
        mid=(l+r)//2
        if args.audit:
            for j in range(l,r):
                active=sorted(((a,b,z) for (k,ll,rr,a,b),z in seen.items() if k==key and ll<=j<rr and z['ok'] and a<q and b>p),key=lambda row:row[:2])
                x=p
                for a,b,z in active:
                    if a>x:break
                    x=max(x,b)
                assert x>=q,(key,j,p,q,x)
            covered.append(key);continue
        # Reuse all previous coefficient sections, so repairs refine only gaps.
        knots={l,r,mid}
        for (k,ll,rr,pp,qq),z in seen.items():
            if k==key and pp==p and qq==q and l<=ll<rr<=r:knots.update([ll,rr])
        success=True
        for aa,bb in zip(sorted(knots),sorted(knots)[1:]):
            pool=sorted((pp,qq) for (k,ll,rr,pp,qq),z in seen.items() if k==key and ll<=aa<bb<=rr and z['ok'] and qq>p and pp<q)
            x=p
            for pp,qq in pool+[(q,q)]:
                if pp>x:
                    success=test(key,aa,bb,x,min(pp,q),args.depth) and success
                x=max(x,qq)
                if x>=q:break
        a=success;b=True
        if a and b:covered.append(key)
    if args.audit:
        for (key,l,r,p,q),z in seen.items():
            if not z['ok']:continue
            data=(folder/z['dual']).read_bytes();assert run.digest(data)==z['sha256']
            sys0=mat(key,l,r,p,q)
            if z.get('model')=='matched-optimized':
                sys.path.insert(0,str(run.CONT/'matched'))
                import matched_rows
                sys0=matched_rows.augment_native(sys0,arch[key][0][0],F(l,10000),F(r,10000),p,q,run.T)
            bound=base.certify(sys0,json.loads(gzip.decompress(data)))
            assert bound==F(z['upper']) and bound<=run.T
    result=dict(covered=covered,total=len(gaps),target=str(run.T),fine_sha256=run.digest(fine_log.read_bytes()),audit=args.audit)
    run.dump(folder/('verified.json' if args.audit else 'progress.json'),run.js(result));print('FINE SUMMARY',len(covered),len(gaps),flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--depth',type=int,default=1);ap.add_argument('--audit',action='store_true');ap.add_argument('--optimized',action='store_true');ap.add_argument('--axis',choices=['density','coefficient'],default='coefficient');ap.add_argument('--rounds',type=int,default=12);main(ap.parse_args())
