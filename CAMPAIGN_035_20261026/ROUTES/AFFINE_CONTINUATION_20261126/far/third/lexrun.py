"""Serial enhanced search and full proof replay with the global additive-count rows."""
import argparse
from collections import Counter
from fractions import Fraction as F
import fcntl
import json
from pathlib import Path
import sys
import tempfile

import model
import scan
import search
import verify

H=model.HERE
n=model.native
LEX="29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1"
MASTER="36408931727fd921ed49e175d69a557b731f7920c600ce2637a701af8fc59ba2"


def prepare(baseline):
    old_id=n.digest(n.content(dict(baseline=n.digest(baseline),solver=n.digest(Path(search.__file__).read_bytes()),
                                   matched_rows=search.MATCH,separable=search.SEP)))
    search.imports()
    sys.path.insert(0,str(H.parent.parent/"dual_search"))
    import lex_counts
    import master_prices
    assert n.digest(Path(lex_counts.__file__).read_bytes())==LEX
    assert n.digest(Path(master_prices.__file__).read_bytes())==MASTER
    original_price=search.price
    def with_counts(mat,mode,l,r,p,q):
        charged=original_price(mat,mode,l,r,p,q)
        return lex_counts.augment(charged,F(l,10000),F(r,10000),p,q)
    old_search=search.separable.search
    def accelerated(mat,cert,t):
        u,c,count=old_search(mat,cert,t)
        if u>t:
            cross=len(mat[4][1]);indices=list(range(max(0,cross-36)+3,cross,4))
            result=master_prices.search(mat,c,t,rounds=8,extra_cross_ids=indices)
            if result is not None and result[0]<u:
                v,d,it=result
                assert n.base.certify(mat,d)==v
                return v,d,count+it
        return u,c,count
    search.price=with_counts
    search.separable.search=accelerated
    previous=search.BOX
    search.BOX=H/"lex_search"
    search.BOX.mkdir(exist_ok=True)
    search.run_id=n.digest(n.content(dict(previous_run=old_id,driver=n.digest(Path(__file__).read_bytes()),
                                         lex=LEX,master=MASTER)))
    return old_id,previous


def go(old_id,prev,summary,depth):
    roots=[(r["source"],r["l"],r["r"],F(r["a"]),F(r["b"]),None,0) for r in summary["pending"]]
    roots.sort(key=lambda c:(n.saved[c[0]][0][0],c[1],c[3]))
    work=roots
    accepted=[]; unresolved=[]
    while work:
        nex=[]
        for key,l,r,p,q,parent,d in work:
            name=search.ident(key,l,r,p,q)+".json"
            if (prev/name).is_file() and not (search.BOX/name).exists():
                prevrow=json.loads((prev/name).read_bytes())
                assert (prevrow["key"],prevrow["l"],prevrow["r"],F(prevrow["p"]),F(prevrow["q"]),prevrow["depth"],prevrow["inputs"])==(key,l,r,p,q,d,old_id)
                if prevrow["state"]=="accepted":
                    # Zero prices on appended global rows preserve an earlier
                    # exact certificate and its exact rational value.
                    assert search.verify_box(prevrow,True)==F(prevrow["upper"])
                    row={**prevrow,"inputs":search.run_id,"previous_receipt":n.digest((prev/name).read_bytes())}
                    n.write_json(search.BOX/name,row)
                elif prevrow.get("candidate_digest"):
                    parent=prevrow
            row=search.try_box(key,l,r,p,q,parent,d)
            if row["state"]=="accepted":accepted.append(row)
            elif d<depth:nex.extend((key,*c,row,d+1) for c in search.children(row))
            else:unresolved.append(row)
        scan.log(f"Lex depth {work[0][-1]}: {len(accepted)} accepted leaves, {len(nex)} queued, {len(unresolved)} terminal misses.")
        work=nex
    n.write_json(H/"lex_frontier.json",dict(target=str(model.TARGET),inputs=search.run_id,complete=not unresolved,
                 accepted=len(accepted),unresolved=unresolved))


def fresh(original,raw):
    geometry=sorted(model.geometry(),key=lambda c:(c[1],c[2],n.saved[c[0]][0],c[3],c[4]))
    assert {model.receipt(c).name for c in geometry}==set(original["receipt_digests"])
    for name,h in original["receipt_digests"].items():assert n.digest((H/"receipts"/name).read_bytes())==h
    stats=Counter(); bounds=[]; accepted=[]
    for key,l,r,p,q in geometry:
        c=scan.load((key,l,r,p,q));a,b=model.cuts(l,r,p,q)
        if a>=b:
            assert c["status"]=="analytic" and min(verify.low_bound(q),verify.high_bound(l,r,p))<=model.TARGET
            stats["analytic"]+=1;continue
        if p<a:assert verify.low_bound(a)<=model.TARGET
        if b<q:assert verify.high_bound(l,r,b)<=model.TARGET
        if c["status"]=="native":
            lo,hi=F(c["lo"]),F(c["hi"])
            assert p<=lo<=a<b<=hi<=q
            u=n.base.certify(model.matrix(key,l,r,lo,hi),model.candidates(key)[c["dual"]])
            assert u==F(c["upper"])<=model.TARGET
            bounds.append(u);stats["old_dual"]+=1
        else:
            assert c["status"]=="pending"
            branch=verify.certify_tree(key,l,r,a,b,0)
            for v,kind,tag in branch:
                bounds.append(v);accepted.append(tag);stats["repaired_"+kind]+=1
            stats["repaired_roots"]+=1
    assert F(5,8)+(1-F(model.RIGHT,10000))/16==model.TARGET and max(bounds)<=model.TARGET
    n.write_json(H/"verified.json",dict(**model.identity(),complete=True,proof="lex",coefficient_range=["114/125","1"],
        numeric_upper_coefficient="19/20",counts=stats,native_bounds=len(bounds),max_numeric=str(max(bounds)),
        baseline_sha=n.digest(raw),search_id=search.run_id,repaired_ids=accepted,lex_sha=LEX,master_sha=MASTER))
    scan.log(f"Complete fresh lex replay: {len(bounds)} native bounds, maximum {max(bounds)}.")


def main():
    pa=argparse.ArgumentParser();pa.add_argument("profiles",nargs="?");pa.add_argument("--depth",type=int,default=5)
    pa.add_argument("--fresh",action="store_true");args=pa.parse_args()
    with tempfile.TemporaryDirectory(prefix="levine-lex-far-") as temp:
        model.setup(temp,args.profiles)
        raw=(H/"baseline.json").read_bytes();original=json.loads(raw)
        assert all(original[k]==v for k,v in model.identity().items())
        oldid,prev=prepare(raw)
        if not args.fresh:go(oldid,prev,original,args.depth)
        snapshot=json.loads((H/"lex_frontier.json").read_bytes())
        assert snapshot["inputs"]==search.run_id
        if snapshot["complete"]:fresh(original,raw)
        else:scan.log(f"Lex terminal frontier retains {len(snapshot['unresolved'])} unresolved cells.")


if __name__=="__main__":
    with (H/"lex.log").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
