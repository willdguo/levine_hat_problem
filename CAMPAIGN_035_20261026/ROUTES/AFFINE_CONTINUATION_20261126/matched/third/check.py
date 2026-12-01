"""Serial native/paid/lex/rooted discovery and exact replay at signed 201/320."""
import argparse
from collections import Counter
import fcntl
from fractions import Fraction as F
from functools import lru_cache,partial
import gzip
import importlib
import json
import os
from pathlib import Path
import pickle
import sys
import time

HERE=Path(__file__).resolve().parent
STRONG=HERE.parent/'stronger'
ROUTE=HERE.parents[1]
sys.path.insert(0,str(STRONG))
import run_slab as proof
TARGET=F(201,320)
PKT_SHA='8ae3abee63ee98240b96440720b3a9c10088582a9462ba9931e4acffd2758692'
VERIFY_SHA='b0e56bb84397a8c04a36ef620f27faa6fb9bbbef6ca106bea3856e842f92b1f1'
ARC='r31_signed_middle_upper'
MODES=('paid','archive','matched','kernel','raw-grid')
ROWS={
 'matched_rows':(HERE.parent/'matched_rows.py','2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1'),
 'kernel_count_rows':(HERE.parent/'kernel_count_rows.py','769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
 'lex_counts':(ROUTE/'dual_search/lex_counts.py','29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1'),
 'raw_rooted':(HERE.parent/'raw_rooted.py','8bacd24abb862a8ed5388ea3f4718178dbb3ccbf5ba491085b82b60887f62c35'),
}
SIMPLEX=ROUTE/'far/upper_delegated'
SIMPLEX_SHA='bc338e1a0a0989054294c4a2efc1c67b25bdeeb09e499c7a5e42765b4dac57a5'
WARM_SHA='792d765b1da59526036abd804498d540978867e118683639fb01e57ac474f2a7'


def encode_box(box):
    return [box[0],box[1],str(box[2]),str(box[3])]


def run(args):
    assert __debug__
    for name in ('OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OMP_NUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    exp=proof.verified_experiments(args.work)
    cache=(args.work/'profiles.pkl').read_bytes()
    assert proof.sha(cache)==proof.PROFILES
    for path,pin in ROWS.values():assert proof.sha(path.read_bytes())==pin
    sys.path[:0]=[str(exp),str(HERE.parent),str(ROUTE/'dual_search'),str(SIMPLEX)]
    sys.dont_write_bytecode=True
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    mod={name:importlib.import_module(name) for name in ROWS}
    for name,module in mod.items():assert proof.sha(Path(module.__file__).read_bytes())==ROWS[name][1]
    assert proof.sha((SIMPLEX/'native_simplex.py').read_bytes())==SIMPLEX_SHA
    assert proof.sha((SIMPLEX/'warm_lp.py').read_bytes())==WARM_SHA
    import native_simplex
    from scipy.sparse import block_diag,csr_matrix
    # Dense-to-CSR assembly alone avoids filling the block diagonal with zeros.
    native_simplex.block_diag=lambda matrices,**kw:block_diag([csr_matrix(a) for a in matrices],**kw)
    profiles=pickle.loads(cache)
    packet_dir=STRONG/'proof_packet'
    pdata=(packet_dir/'central_6284.json.gz').read_bytes()
    assert proof.sha(pdata)==PKT_SHA and proof.sha((packet_dir/'verify.py').read_bytes())==VERIFY_SHA
    packet=json.loads(gzip.decompress(pdata))
    assert F(packet['target'])==F(1571,2500) and len(packet['leaves'])==921
    archive=(exp/(ARC+'.json.gz')).read_bytes()
    assert proof.sha(archive)==proof.ARCHIVES[ARC]
    records=json.loads(gzip.decompress(archive))
    initial=[]
    for i,leaf in enumerate(packet['leaves']):
        k=leaf['key'];l,r,p,q=leaf['box'];box=l,r,F(p),F(q)
        a,b,x,y=native.cover.rectangle(k)
        assert a<=l<r<=b and x<=box[2]<box[3]<=y
        assert leaf['method'] in MODES and leaf['key'] in records
        initial.append((k,box,i))
    native.cover.check_cover([box for _,box,_ in initial],TARGET,8500,8650,allow_overlaps=True)
    params=dict(target=str(TARGET),source=proof.PIN,archive=ARC,archive_sha=proof.ARCHIVES[ARC],
                profiles_sha=proof.PROFILES,donor_packet=PKT_SHA,donor_tile_count=len(initial),
                rows={k:v[1] for k,v in ROWS.items()},solver=[SIMPLEX_SHA,WARM_SHA],
                experiment_sha=proof.sha(Path(__file__).read_bytes()))
    encoded=proof.jsonbytes(params)
    if not (HERE/'inputs.json').exists():proof.atomic(HERE/'inputs.json',encoded)
    assert (HERE/'inputs.json').read_bytes()==encoded
    ip=proof.sha(encoded)
    def okref(k,box,i):
        return proof.sha(proof.jsonbytes([k,encode_box(box),i]))[:24]
    def retrieve(k,box,i):
        loc=HERE/'receipts'/(okref(k,box,i)+'.json')
        if not loc.exists():return None
        rr=json.loads(loc.read_bytes())
        assert rr['inputs']==ip and rr['box']==encode_box(box) and rr['key']==k and rr['source_index']==i
        assert rr['passed']==(F(rr['upper'])<=TARGET)
        if 'dual_sha' in rr: assert (HERE/'duals'/(rr['dual_sha']+'.json.gz')).exists()
        return rr
    def write(k,box,i,upper,method,stage,donor=None,cert=None,diagnostic=None):
        # Always retain the numerically best exact upper obtained on this box.
        prior=retrieve(k,box,i)
        if prior and F(prior['upper'])<=upper:return prior
        rr=dict(key=k,box=encode_box(box),source_index=i,method=method,upper=str(upper),
                passed=upper<=TARGET,attempt=stage,inputs=ip)
        if cert is not None:
            blob=gzip.compress(proof.jsonbytes(cert),mtime=0)
            sha=proof.sha(blob);f=HERE/'duals'/(sha+'.json.gz')
            if not f.exists():proof.atomic(f,blob)
            rr['dual_sha']=sha
        else:rr['donor']=donor
        if diagnostic is not None:rr['discovery']=diagnostic
        if prior:
            name=okref(k,box,i)+'-'+proof.sha(proof.jsonbytes(prior))[:12]+'.json'
            (HERE/'superseded').mkdir(exist_ok=True)
            proof.atomic(HERE/'superseded'/name,proof.jsonbytes(prior))
        proof.atomic(HERE/'receipts'/(okref(k,box,i)+'.json'),proof.jsonbytes(rr))
        return rr
    def donor(i):
        h=packet['leaves'][i]
        if 'dual' in h:return [packet['parts'][j] for j in packet['duals'][h['dual']]]
        return records[h['key']][1][1]
    def receipt_certificate(rr):
        if 'dual_sha' not in rr:return donor(rr['source_index'])
        f=HERE/'duals'/(rr['dual_sha']+'.json.gz');data=f.read_bytes();assert proof.sha(data)==rr['dual_sha']
        return json.loads(gzip.decompress(data))
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    def matrix(k,box,method):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000);detail,width=records[k][0]
        sel=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
        mat=native.refined.matrix(sel,m,n,p,q,TARGET)
        if method in ('matched','kernel','raw-grid'):
            mat=mod['matched_rows'].augment_native(mat,detail,m,n,p,q,TARGET)
        if method in ('kernel','raw-grid'):
            mat=mod['kernel_count_rows'].augment_native(mat,p,q,m)
            mat=mod['lex_counts'].augment(mat,m,n,p,q)
        if method=='raw-grid':mat=mod['raw_rooted'].augment(mat,detail,m,n,p,q)
        return mat
    def compatible(seed,mat):
        if len(seed)==len(mat[2])+3:
            try:base.certify(mat,seed);return seed,False
            except (IndexError,AssertionError):pass
        def fit(row,count):return [[j,z] for j,z in row if 0<=j<count]
        local=seed[2:-1]
        return [fit(seed[0],len(mat[0])),fit(seed[1],mat[0].shape[1]-1),
                *[fit(local[j*len(local)//len(mat[2])],len(b)) if local else [] for j,b in enumerate(mat[2])],
                fit(seed[-1],len(mat[4][1]))],True
    def analytic(box):
        l,_,p,_=box
        return max(F(5,8),F(17,16)-(F(l,10000)+p)/4)
    def scan(k,box,i):
        rr=retrieve(k,box,i)
        if rr:return rr
        upper=analytic(box)
        if upper<=TARGET:return write(k,box,i,upper,'paid','analytic')
        method=packet['leaves'][i]['method']
        if method=='paid':method='archive'
        mat=matrix(k,box,method)
        cert,fitted=compatible(donor(i),mat)
        score=base.certify(mat,cert)
        if upper<score:return write(k,box,i,upper,'paid','analytic-near')
        return write(k,box,i,score,method,'packed-donor',i,cert if fitted else None)
    def summary():
        out=[retrieve(k,box,i) for k,box,i in initial]
        present=[r for r in out if r];passed=[r for r in present if r['passed']]
        rep=dict(target=str(TARGET),verified_parent_tiles=len(passed),scanned_parent_tiles=len(present),
                 parent_tiles=len(initial),remaining_direct=len(present)-len(passed),
                 accepted_methods=Counter(r['method'] for r in passed),
                 max_recorded_upper=str(max((F(r['upper']) for r in present),default=F(0))))
        proof.atomic(HERE/'progress.json',proof.jsonbytes(rep));return rep
    def priority(it):
        k,(l,r,p,q),i=it
        detail,width=records[k][0]
        # Test the old central bottleneck first, then nearby coefficient bins.
        return (abs(l-8550),l,r,detail,width,p,q)
    if args.stage=='verify':
        boxes=[]
        for k,box,i in sorted(initial,key=priority):
            r=retrieve(k,box,i)
            if r is None:continue
            if r['method']=='paid':val=analytic(box)
            else:val=base.certify(matrix(k,box,r['method']),receipt_certificate(r))
            assert val==F(r['upper']),(k,box)
            if val<=TARGET:boxes.append(box)
        if args.require_cover:native.cover.check_cover(boxes,TARGET,8500,8650,allow_overlaps=True)
        proof.log('Freshly replayed',len(boxes),'passing parent tiles')
        return
    if args.stage=='scan':
        for k,box,i in initial:
            if analytic(box)<=TARGET:scan(k,box,i)
        st=summary();proof.log('Analytic/previous strict cover',st['verified_parent_tiles'],'/921')
        remaining=[a for a in initial if retrieve(*a) is None]
        for j,(k,box,i) in enumerate(sorted(remaining,key=priority),1):
            scan(k,box,i)
            if j%8==0 or j==len(remaining):
                st=summary();proof.log('Direct in this scan',j,'/',len(remaining),'passed',st['verified_parent_tiles'],'/921')
        return
    basis={}
    incomplete=[a for a in initial if not (retrieve(*a) or {}).get('passed')]
    for j,(k,box,i) in enumerate(sorted(incomplete,key=priority),1):
        current=scan(k,box,i)
        if current['passed']:continue
        final_attempt=HERE/'solves'/(okref(k,box,i)+'.json')
        if final_attempt.exists() and not args.retry:continue
        mat=matrix(k,box,'raw-grid')
        upper,cert,diagnostic=native_simplex.discover(mat,basis)
        assert upper==base.certify(mat,cert)
        rr=write(k,box,i,upper,'raw-grid','full-simplex',cert=cert,diagnostic=diagnostic)
        (HERE/'solves').mkdir(exist_ok=True)
        proof.atomic(final_attempt,proof.jsonbytes(dict(box=encode_box(box),exact_upper=str(upper),incumbent=rr['upper'],
                                                      key=k,passed=rr['passed'],diagnostic=diagnostic,inputs=ip)))
        if 'dual_sha' in rr:assert base.certify(matrix(k,box,rr['method']),receipt_certificate(rr))==F(rr['upper'])
        if j%4==0 or j==len(incomplete):
            st=summary();proof.log('Reoptimized',j,'/',len(incomplete),'covered',st['verified_parent_tiles'],'/921')
        if args.limit and j>=args.limit:break


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('scan','repair','verify'))
    ap.add_argument('--work',type=Path,required=True);ap.add_argument('--limit',type=int)
    ap.add_argument('--require-cover',action='store_true');ap.add_argument('--retry',action='store_true')
    args=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(args)
