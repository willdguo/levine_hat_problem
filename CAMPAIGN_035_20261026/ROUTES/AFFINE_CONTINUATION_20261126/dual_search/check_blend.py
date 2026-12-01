"""Exercise the proposal routine on one real, pinned certificate matrix."""
import gzip
import hashlib
import json
import pickle
import sys
from fractions import Fraction as F
from pathlib import Path

HERE=Path(__file__).resolve().parent
ex=Path(sys.argv[1]); cache=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(cache).hexdigest()=="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
sys.path.insert(0,str(ex));sys.path.insert(0,str(HERE.parent/"matched"))
import r26_refined_dense as native
import r26_conditional_verify as base
from r26_high_moments import rectangle
from matched_rows import augment_native
import blend

data=(ex/"r31_signed_middle_upper.json.gz").read_bytes()
assert hashlib.sha256(data).hexdigest()=="72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491"
data=json.loads(gzip.decompress(data))
key="8550/8600/37/64/19/32"
(l,r,p,q)=rectangle(key); m,n=F(l,10000),F(r,10000)
(detail,width),record=data[key]
assert record[0]=="dual"
profiles=pickle.loads(cache); target=F(1571,2500)
context=native.prepare(*profiles,m,n,F(width),detail)
parts=native.rows_at(context,profiles[2],m,n,p,q,target)
system=augment_native(native.matrix(parts,m,n,p,q,target),detail,m,n,p,q,target)
seeds=[record[1]]
for k,row in data.items():
    a,b,u,v=rectangle(k)
    if a==l and b==r and row[0]==[detail,width] and min(abs(p-u),abs(q-v))<F(1,20) and k!=key:
        seeds.append(row[1][1])
old=base.certify(system,seeds[0])
val,cert=blend.search(system,seeds,target)
assert val==base.certify(system,cert)<=old
out=dict(key=key,premise=str(target),original=str(old),blended=str(val),donors=len(seeds))
print(json.dumps(out),flush=True)
if val<=target:
    (HERE/'blend_test_dual.json.gz').write_bytes(gzip.compress(json.dumps(cert).encode(),mtime=0))
(HERE/'blend_test.json').write_text(json.dumps(out,indent=2)+'\n')
