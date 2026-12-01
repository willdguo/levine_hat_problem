"""Try exact rational kernel-deficit count cuts on one hard upper-wing rectangle."""
from pathlib import Path
from fractions import Fraction as F
from hashlib import sha256
from functools import lru_cache
import sys, gzip, json, pickle, time, os
import numpy as np

root=Path(__file__).resolve().parent
support=root.parent/'matched'
fast=root.parent/'far'/'middle_stronger'
ex=Path(sys.argv[1]); cache=Path(sys.argv[2])
sys.path[:0]=[str(ex),str(support),str(fast)]
import kernel_count_rows as counts
import lex_counts
import separable
import r26_refined_dense as native
import r26_conditional_verify as base
import r26_high_moments as geometry

target=F(1571,2500)
key="8659/8662/33/64/133/256"
folder=root/'lex-cell'
folder.mkdir(exist_ok=True)
data=(ex/'r31_signed_upper_wing.json.gz').read_bytes()
assert sha256(data).hexdigest()=="65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0"
entry=json.loads(gzip.decompress(data))[key]
(detail,width),(kind,seed)=entry
assert kind=='dual' and detail==25
raw=cache.read_bytes()
assert sha256(raw).hexdigest()=="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
profiles=pickle.loads(raw)
l,r,p,q=geometry.rectangle(key)

@lru_cache(maxsize=4)
def context(a,b):
    return native.prepare(*profiles,F(a,10000),F(b,10000),F(width),detail)

def test(a,b,p,q,seed):
    m,n=F(a,10000),F(b,10000)
    selected=native.rows_at(context(a,b),profiles[2],m,n,p,q,target)
    src=native.matrix(selected,m,n,p,q,target)
    paid=base.local_row([(k,min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,n))) for k in range(5)]
                        +[(15+k,-1) for k in range(5)])
    blocks=[np.vstack((block,np.pad(paid,(0,block.shape[1]-20)))) for block in src[2]]
    system=counts.augment_native((src[0],src[1],blocks,*src[3:]),p,q,m)
    system=lex_counts.augment(system,m,n,p,q)
    label='-'.join(str(v).replace('/','_') for v in (a,b,p,q))
    prev=folder/(label+'.json')
    if prev.is_file():
        receipt=json.loads(prev.read_text())
        if 'dual_sha256' in receipt:
            packed=(folder/receipt['dual_file']).read_bytes()
            if sha256(packed).hexdigest()!=receipt['dual_sha256']:
                raise AssertionError('saved multiplier hash mismatch')
            cert=json.loads(gzip.decompress(packed))
            assert base.certify(system,cert)==F(receipt['bound'])<=target
            return True,cert
    try:
        value,dual,solved=separable.search(system,seed,target)
    except (AssertionError,IndexError):
        value,dual=F(1),None
    if value>target:
        dual=base.discover(system)
        value=base.certify(system,dual)
    h=dict(key=key,left=a,right=b,p=str(p),q=str(q),target=str(target),bound=str(value))
    if value<=target:
        encoded=gzip.compress(json.dumps(dual,separators=(',',':')).encode(),mtime=0)
        out=folder/(label+'.dual.json.gz');out.write_bytes(encoded)
        assert base.certify(system,json.loads(gzip.decompress(out.read_bytes())))==value
        h.update(dual_file=out.name,dual_sha256=sha256(encoded).hexdigest())
    (folder/(label+'.json')).write_text(json.dumps(h,indent=2)+'\n')
    print(label, value, float(value-target),flush=True)
    return value<=target,dual

def branch(a,b,p,q,depth,seed):
    ok,local=test(a,b,p,q,seed)
    if ok:
        return [(a,b,p,q)]
    if depth==0:
        return []
    mid=(p+q)/2
    left=branch(a,b,p,mid,depth-1,local)
    right=branch(a,b,mid,q,depth-1,local)
    return left+right
ok,donor=test(l,r,p,q,seed)
leaves=[(l,r,p,q)] if ok else []
if not ok:
    for a in range(l,r):
        leaves+=branch(a,a+1,p,q,4,donor)
def covered(a,b):
    ranges=sorted((lo,hi) for i,j,lo,hi in leaves if i<=a<b<=j)
    cursor=p
    for lo,hi in ranges:
        if lo>cursor: return False
        cursor=max(cursor,hi)
    return cursor>=q
complete=all(covered(a,a+1) for a in range(l,r))
result=dict(key=key,target=str(target),complete=complete,
            leaves=[[a,b,str(lo),str(hi)] for a,b,lo,hi in leaves])
(folder/'coverage.json').write_text(json.dumps(result,indent=2)+'\\n')
print('Full rectangle covered:',complete,'leaves',len(leaves),flush=True)
