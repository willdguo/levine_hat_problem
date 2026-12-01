"""Serial exact search. Failed boxes retain their best integer proposal for their children."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import partial
import gzip
import json
import os
from pathlib import Path
import tempfile
import warnings

import model
import scan

H=model.HERE
n=model.native
MATCH="2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1"
SEP="e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c"
BOX=H/"search"
DUALS=H/"duals"


def price(mat,mode,l,r,p,q):
    m,z=F(l,10000),F(r,10000)
    if mode==36:return matched_rows.augment_native(mat,mode,m,z,p,q,model.TARGET)
    assert mode==25
    # On every kernel bin, all four derivative points have the actual uniform
    # exterior marginal. The high deficit is at least the paid raw high loss.
    import numpy as np
    line=n.base.local_row([(k,min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,z))) for k in range(5)]
                          +[(15+k,-1) for k in range(5)])
    b=[np.vstack((block,np.pad(line,(0,block.shape[1]-len(line))))) for block in mat[2]]
    return (mat[0],mat[1],b,*mat[3:])


def ident(key,l,r,p,q):
    return n.digest(n.content([key,l,r,str(p),str(q)]))[:24]


def write_dual(tag,cert):
    data=gzip.compress(n.content(cert),mtime=0)
    digest=n.digest(data)
    dest=DUALS/(digest+".json.gz")
    if not dest.exists():
        with tempfile.NamedTemporaryFile(dir=DUALS,delete=False) as f:
            f.write(data)
            f.flush()
            os.fsync(f.fileno())
        os.replace(f.name,dest)
    return digest


def read_dual(digest):
    data=(DUALS/(digest+".json.gz")).read_bytes()
    assert n.digest(data)==digest
    return json.loads(gzip.decompress(data))


def try_box(key,l,r,p,q,parent=None,depth=0):
    tag=ident(key,l,r,p,q)
    file=BOX/(tag+".json")
    base=dict(key=key,l=l,r=r,p=str(p),q=str(q),depth=depth,inputs=run_id)
    if file.is_file():
        row=json.loads(file.read_bytes())
        assert all(row[a]==v for a,v in base.items())
        return row
    mode=n.saved[key][0][0]
    mat=model.matrix(key,l,r,p,q)
    trials=[]; viable=[]
    def probe(kind,cert,sys,bank=None):
        try:u=n.base.certify(sys,cert)
        except (IndexError,AssertionError):return None
        trials.append([kind,str(u)])
        viable.append((u,kind,cert,bank))
        return u
    for bank,c in model.candidates(key).items():probe("native",c,mat,bank)
    aug=price(mat,mode,l,r,p,q)
    if parent and parent.get("candidate_digest"):
        c=read_dual(parent["candidate_digest"])
        probe(parent["system"],c,mat if parent["system"]=="native" else aug)
    best=min(viable,key=lambda z:z[0]) if viable else None
    if best is None or best[0]>model.TARGET:
        if best is not None:
            # Existing 25/36 rows are a prefix when the extra physical
            # inequalities are appended. The old linking and cross prices
            # may therefore initialize the per-group search.
            try:
                z,c,_=separable.search(aug,best[2],model.TARGET)
                u=probe("augmented",c,aug)
                assert z==u
            except (IndexError,AssertionError,ValueError):
                pass
        best=min(viable,key=lambda z:z[0]) if viable else None
    if best is None or best[0]>model.TARGET:
        c=n.base.discover(aug)
        probe("augmented",c,aug)
        best=min(viable,key=lambda z:z[0])
    u,method,c,bank=best
    row=dict(**base,system=method,upper=str(u),trials=trials,state="accepted" if u<=model.TARGET else "split")
    if bank is not None:row["bank"]=bank
    else:row["candidate_digest"]=write_dual(tag,c)
    n.write_json(file,row)
    return row


def children(row):
    l,r,p,q=row["l"],row["r"],F(row["p"]),F(row["q"])
    if row["depth"]%2==1 and r-l>=2:
        h=(l+r)//2;return [(l,h,p,q),(h,r,p,q)]
    half=(p+q)/2;return [(l,r,p,half),(l,r,half,q)]


def verify_box(row,upper):
    key,l,r,p,q=row["key"],row["l"],row["r"],F(row["p"]),F(row["q"])
    mat=model.matrix(key,l,r,p,q)
    if row["system"]=="augmented":mat=price(mat,n.saved[key][0][0],l,r,p,q)
    else:assert row["system"]=="native"
    cert=model.candidates(key)[row["bank"]] if "bank" in row else read_dual(row["candidate_digest"])
    value=n.base.certify(mat,cert)
    assert value==F(row["upper"])
    if upper:assert value<=model.TARGET
    return value


def imports():
    global matched_rows,separable
    import sys
    import scipy.optimize
    scipy.optimize.linprog=partial(scipy.optimize.linprog,options={"threads":1})
    warnings.filterwarnings("ignore",message="Unrecognized options detected.*threads")
    dirs=[H.parent.parent/"matched",H.parent/"middle_stronger"]
    sys.path[:0]=list(map(str,dirs))
    import matched_rows
    import separable
    assert n.digest(Path(matched_rows.__file__).read_bytes())==MATCH
    assert n.digest(Path(separable.__file__).read_bytes())==SEP


def search(args):
    global run_id
    BOX.mkdir(exist_ok=True);DUALS.mkdir(exist_ok=True)
    raw=(H/"baseline.json").read_bytes()
    summary=json.loads(raw)
    assert all(summary[k]==val for k,val in model.identity().items())
    run_id=n.digest(n.content(dict(baseline=n.digest(raw),solver=n.digest(Path(__file__).read_bytes()),matched_rows=MATCH,separable=SEP)))
    roots=[(r["source"],r["l"],r["r"],F(r["a"]),F(r["b"]),None,0) for r in summary["pending"]]
    roots.sort(key=lambda c:(n.saved[c[0]][0][0],c[1],c[3]))
    work=roots
    accepted=[];unresolved=[]
    scan.log(f"Serial repair queue: {len(roots)} original failures.")
    while work:
        nxt=[]
        for k,l,r,p,q,par,d in work:
            c=try_box(k,l,r,p,q,par,d)
            if c["state"]=="accepted":
                if args.replay:verify_box(c,True)
                accepted.append(c)
            elif d<args.depth:nxt.extend((k,*child,c,d+1) for child in children(c))
            else:unresolved.append(c)
        scan.log(f"Depth {work[0][-1]} done. {len(accepted)} accepted leaves, {len(nxt)} queued, {len(unresolved)} terminal misses.")
        work=nxt
    data=dict(target=str(model.TARGET),complete=not unresolved,accepted_count=len(accepted),
              accepted=[ident(r["key"],r["l"],r["r"],F(r["p"]),F(r["q"])) for r in accepted],
              largest_accepted_upper=str(max((F(x["upper"]) for x in accepted),default=F(0))),
              pending=unresolved,inputs=run_id,baseline=n.digest(raw))
    n.write_json(H/"repair_summary.json",data)
    scan.log(f"Terminal repair: {len(accepted)} accepted leaves; {len(unresolved)} pending.")


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("profiles",nargs="?");ap.add_argument("--depth",type=int,default=5)
    ap.add_argument("--replay",action="store_true")
    args=ap.parse_args()
    assert args.depth>=0
    with tempfile.TemporaryDirectory(prefix="far-201-repair-") as temp:
        model.setup(temp,args.profiles);imports();search(args)


if __name__=="__main__":
    import fcntl
    with (H/"search.log").open("a") as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
