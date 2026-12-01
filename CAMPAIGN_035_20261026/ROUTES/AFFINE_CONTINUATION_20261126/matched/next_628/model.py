"""Reconstruct M05 central native rows under the stricter signed premise."""
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import pickle
import sys

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parents[1]
OLD=HERE.parent/'third/proof_packet_201_320'
TARGET=F(157,250)
STAGE5=F(201,320)
PREVIOUS_VERIFIER='1cd4b27aa16f24e0a8b5b5a30f5a1c2e4b0770c93521975e7729da90a902da48'
PREVIOUS_PAYLOAD='24e6133ee15080f77693e94b3fbb3d03f1c6d3b01708bce739d3e7c048fd680b'

def sha(file):return hashlib.sha256(Path(file).read_bytes()).hexdigest()
def pin(path,signature):
    assert sha(path)==signature,path
    return Path(path)
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec);sys.modules[name]=module
    spec.loader.exec_module(module)
    return module

def initialize(work):
    assert __debug__
    global old,leaves,parts,duals,archive,profiles,helpers,base,native,identity
    for k in ('OMP_NUM_THREADS','HIGHS_THREADS','VECLIB_MAXIMUM_THREADS','OPENBLAS_NUM_THREADS'):
        os.environ[k]='1'
    sys.dont_write_bytecode=True
    old=load('strict_central_predecessor',pin(OLD/'verify.py',PREVIOUS_VERIFIER))
    obj=json.loads(gzip.decompress(pin(OLD/'central_201_320.json.gz',PREVIOUS_PAYLOAD).read_bytes()))
    assert F(obj['target'])==F(obj['ceiling'])==STAGE5 and len(obj['leaves'])==602
    pieces=obj['leaves'],obj['parts'],obj['duals']
    leaves,parts,duals=pieces
    ck=work/'tree/research_checkpoints/levine_v2/affine_20261119'
    if (ck/'SHA256SUMS.json').is_file():
        exp=old.checkpoint_experiments(ck)
    else:
        # Minimal profile caches retain only the native experiment files.
        # Compare every file to the pinned Git tree and reject extra sources.
        checker=load('central_native_tree_check',HERE.parent/'stronger/run_slab.py')
        assert checker.PIN==obj['source']
        exp=checker.verified_experiments(work)
    sys.path[:0]=[str(exp),str(HERE.parent),str(ROUTE/'dual_search')]
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    assert base.MULTIPLIER==2**22 and base.COEFFICIENT==2**25
    profiles=pickle.loads(pin(work/'profiles.pkl',old.PROFILE_SHA).read_bytes())
    archive=json.loads(gzip.decompress(pin(exp/(old.ARCHIVE+'.json.gz'),old.ARCHIVE_SHA).read_bytes()))
    paths={k:pin(ROUTE/path,digest) for k,(path,digest) in old.ROWS.items()}
    sys.path[1:1]=[str(p.parent) for p in paths.values()]
    helpers={k:load(k,p) for k,p in paths.items()}
    identity=dict(target=str(TARGET),source=obj['source'],checkpoint=old.CHECKPOINT_MANIFEST,profiles=old.PROFILE_SHA,
                  archive=old.ARCHIVE_SHA,previous=PREVIOUS_PAYLOAD,previous_verifier=PREVIOUS_VERIFIER,
                  helpers={k:old.ROWS[k][1] for k in helpers},model=sha(Path(__file__)))
    out=json.dumps(identity,sort_keys=True,separators=(',',':')).encode()
    inp=HERE/'inputs.json'
    if inp.exists():assert inp.read_bytes()==out
    else:inp.write_bytes(out)
    return sha(inp)

def encoded(box):return [box[0],box[1],str(box[2]),str(box[3])]
def decode(box):return box[0],box[1],F(box[2]),F(box[3])
def param(h):
    return archive[h['key']][0] if 'key' in h else (40,'1/250')
def donor(h):
    if 'dual' in h:return [parts[j] for j in duals[h['dual']]]
    return archive[h['key']][1][1]
def analytic(box):
    l,r,p,q=box
    paid=F(17,16)-(F(l,10000)+p)/4
    thin=F(313,500)+(q-F(1,2))/4
    if thin<=paid:return max(F(5,8),thin),'thin'
    return max(F(5,8),paid),'paid'

@lru_cache(maxsize=2)
def context(l,r,d,w):
    return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(w),d)

def matrix(box,method,detail,width):
    l,r,p,q=box;m,n=F(l,10000),F(r,10000)
    selected=native.refined.rows_at(context(l,r,detail,str(width)),profiles[2],m,n,p,q,TARGET)
    mat=native.refined.matrix(selected,m,n,p,q,TARGET)
    if method=='archive':return mat
    assert method in ('matched','kernel','raw-grid','oriented')
    mat=helpers['matched_rows'].augment_native(mat,detail,m,n,p,q,TARGET)
    if method=='matched':return mat
    mat=helpers['kernel_count_rows'].augment_native(mat,p,q,m)
    mat=helpers['lex_counts'].augment(mat,m,n,p,q)
    if method=='kernel':return mat
    mat=helpers['raw_rooted'].augment(mat,detail,m,n,p,q)
    if method=='raw-grid':return mat
    mat=helpers['unsigned_pay'].augment(mat,detail,m,n,p,q,TARGET)
    mat=helpers['kernel_pair_charge'].augment(mat,detail,m,n,p,q)
    return old.oriented_local(mat,detail,m,n,helpers['oriented_rows'])

def price(mat,cert,bits):
    saved=base.MULTIPLIER
    try:
        base.MULTIPLIER=2**bits
        return base.certify(mat,cert)
    finally:base.MULTIPLIER=saved

def missing(domain,regions):
    l,r,p,q=domain
    xs=sorted({l,r}|{x for a,b,c,d in regions for x in (a,b) if l<x<r})
    gaps={}
    for a,b in zip(xs,xs[1:]):
        events=sorted((max(p,c),min(q,d)) for u,v,c,d in regions if u<=a<b<=v and p<d and c<q)
        start=p
        for x,y in [*events,(q,q)]:
            if x>start:
                coll=gaps.setdefault((start,x),[])
                if coll and coll[-1][1]==a:coll[-1]=(coll[-1][0],b)
                else:coll.append((a,b))
            start=max(start,y)
    return [(a,b,p,q) for (p,q),bands in gaps.items() for a,b in bands]
