"""Proof-producing branch tests on a closed exterior-surplus partition."""
import argparse
from collections import OrderedDict
import fcntl
from fractions import Fraction as F
import gzip
import json
import os
from pathlib import Path
import pickle
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
import check as task
import orientation_intervals as oi
import rational_prices
import rows
T=task.TARGET; S0=F(1571,2500)


def main(a):
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    assert __debug__
    l,r,p,q=a.box;l=int(l);r=int(r);p=F(p);q=F(q);m=F(l,10000);n=F(r,10000)
    assert 8500<=l<r<=8650 and F(1,2)<=p<q<=1 and a.parts>=1 and a.width>0
    U=4*(F(3,2)-m/4-2*T);assert U>0
    zbreaks=[U*j/a.parts for j in range(a.parts+1)]
    ex=task.proof.verified_experiments(a.work);native_cache=(a.work/'profiles.pkl').read_bytes()
    assert task.proof.sha(native_cache)==task.proof.PROFILES
    for path,sha in [*task.ROWS.values(),*oi.PINS.values()]:assert task.proof.sha(path.read_bytes())==sha
    assert task.proof.sha((task.SIMPLEX/'native_simplex.py').read_bytes())==task.SIMPLEX_SHA
    assert task.proof.sha((task.SIMPLEX/'warm_lp.py').read_bytes())==task.WARM_SHA
    sys.path[:0]=[str(ex),str(task.HERE.parent),str(task.ROUTE/'dual_search'),str(task.SIMPLEX),
                  str(oi.EXP),str(oi.FAR),str(oi.WING)]
    sys.dont_write_bytecode=True
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows,kernel_count_rows,lex_counts,raw_rooted,unsigned_pay,kernel_pair_charge,oriented_rows,native_simplex
    from scipy.sparse import csr_matrix,block_diag
    from warm_lp import WarmLP
    prof=pickle.loads(native_cache)
    native_simplex.block_diag=lambda inputs,**kw:block_diag([csr_matrix(v) for v in inputs],**kw)
    captured={}
    class Record(WarmLP):
        def solve(self,*args,**kwargs):
            s=super().solve(*args,**kwargs)
            if s.success:captured['x']=np.asarray(s.x).copy()
            return s
    native_simplex.WarmLP=Record
    ctx=native.refined.prepare(*prof,m,n,a.width,40)
    selected=native.refined.rows_at(ctx,prof[2],m,n,p,q,T)
    box=[l,r,str(p),str(q)]
    inhash=task.proof.sha((task.HERE/'inputs.json').read_bytes())
    pars=dict(box=box,source=task.proof.PIN,target=str(T),prior_ceiling=str(S0),parts=a.parts,
              z_edges=list(map(str,zbreaks)),width=str(a.width),detail=40,bits=a.bits,inputs=inhash,
              driver=task.proof.sha(Path(__file__).read_bytes()),surplus_rows=task.proof.sha(Path(rows.__file__).read_bytes()),
              earlier_rows={name:sha for name,(_,sha) in task.ROWS.items()},
              oriented_rows={name:sha for name,(_,sha) in oi.PINS.items()},
              orient_wrapper=task.proof.sha(Path(oi.__file__).read_bytes()),price_code=task.proof.sha(Path(rational_prices.__file__).read_bytes()))
    fb=task.proof.jsonbytes(pars);id_=task.proof.sha(fb)
    folder=HERE/'cases'/id_[:24];folder.mkdir(parents=True,exist_ok=True)
    path=folder/'inputs.json'
    if not path.exists() and a.stage=='search':task.proof.atomic(path,fb)
    assert path.read_bytes()==fb
    basis={};results=[];all_pass=True
    with rational_prices.denominator(base,a.bits):
        for j,(z0,z1) in enumerate(zip(zbreaks,zbreaks[1:])):
            dest=folder/f'branch-{j}.json'
            if a.stage=='search' and dest.exists() and not a.retry:
                stored=json.loads(dest.read_bytes());assert stored['inputs']==id_
                results.append(stored);all_pass &= stored['passed'];continue
            dl,du=rows.ranges(m,n,T,S0,z0,z1)
            impossible=(dl>du or matched_rows.density_ceiling(m,T,dl)<p)
            info=dict(inputs=id_,index=j,surplus=[str(z0),str(z1)],kernel_bounds=[str(dl),str(du)])
            if impossible:
                info.update(passed=True,method='analytic',upper=str(T))
                if a.stage=='verify':assert json.loads(dest.read_bytes())==info
                else:task.proof.atomic(dest,task.proof.jsonbytes(info))
                results.append(info);continue
            sys0=native.refined.matrix(selected,m,n,p,q,T,low=(F(0),z1),high_slack=(F(0),z1))
            sys0=matched_rows.augment_native(sys0,40,m,n,p,q,T,kernel_loss=dl)
            sys0=kernel_count_rows.augment_native(sys0,p,q,m)
            sys0=lex_counts.augment(sys0,m,n,p,q)
            sys0=raw_rooted.augment(sys0,40,m,n,p,q)
            sys0=unsigned_pay.augment(sys0,40,m,n,p,q,T,kernel_loss=dl)
            sys0=kernel_pair_charge.augment(sys0,40,m,n,p,q)
            sys0=oi.oriented_local(sys0,40,m,n,oriented_rows)
            sys0=rows.augment(sys0,m,n,T,S0,z0,z1)
            if a.stage=='verify':
                stored=json.loads(dest.read_bytes());assert stored['inputs']==id_ and stored['surplus']==info['surplus']
                data=(folder/stored['dual']).read_bytes();assert task.proof.sha(data)==stored['sha']
                cert=json.loads(gzip.decompress(data));upper=base.certify(sys0,cert)
                assert F(stored['upper'])==upper;info=stored
            else:
                captured.clear()
                upper,cert,diag=native_simplex.discover(sys0,basis)
                assert upper==base.certify(sys0,cert)
                data=gzip.compress(task.proof.jsonbytes(cert),mtime=0);sha=task.proof.sha(data)
                dual=folder/(sha+'.dual.json.gz')
                if not dual.exists():task.proof.atomic(dual,data)
                assert base.certify(sys0,json.loads(gzip.decompress(dual.read_bytes())))==upper
                info.update(upper=str(upper),passed=upper<=T,method='surplus',dual=dual.name,sha=sha,discovery=diag)
                task.proof.atomic(dest,task.proof.jsonbytes(info))
                if not info['passed'] and 'x' in captured:
                    np.savez_compressed(folder/f'primal-{j}.npz',point=captured['x'])
            all_pass &= upper<=T;results.append(info)
            task.proof.log('Pass' if upper<=T else 'Open',box,j,upper)
    assert len(results)==a.parts
    summary=dict(box=box,target=str(T),inputs=id_,complete_branches=a.parts,passed=bool(all_pass),
                 max_upper=str(max(F(x['upper']) for x in results)),branches=[task.proof.sha(task.proof.jsonbytes(x)) for x in results])
    if a.stage=='verify':assert json.loads((folder/'summary.json').read_bytes())==summary
    else:task.proof.atomic(folder/'summary.json',task.proof.jsonbytes(summary))
    if a.require_cover:assert all_pass,'Incomplete surplus branch cover'


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('search','verify'))
    ap.add_argument('--box',nargs=4,required=True);ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--parts',type=int,default=4);ap.add_argument('--width',type=F,default=F(1,250))
    ap.add_argument('--bits',type=int,default=22);ap.add_argument('--require-cover',action='store_true')
    ap.add_argument('--retry',action='store_true')
    a=ap.parse_args()
    with (task.HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);main(a)
