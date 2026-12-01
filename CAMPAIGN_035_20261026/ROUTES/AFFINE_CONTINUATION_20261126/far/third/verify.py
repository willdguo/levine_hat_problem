"""Single-worker decision check of the completed third-stage far-wing proof."""
from collections import Counter
from fractions import Fraction as F
import json
from pathlib import Path
import sys
import tempfile

import model
import scan
import search

n=model.native
H=model.HERE


def high_bound(l,r,p):
    m,z=F(l,10000),F(r,10000)
    cap=(1-m/2+F(5,8)+(1-p)/2)/2
    if z<=F(139,150) or m>=F(118,125):cap=min(cap,F(27,32)-(m+p)/8)
    return cap


def low_bound(q):return model.native.SPARSE+(q-F(1,2))/4


def certify_tree(key,l,r,p,q,depth):
    tag=search.ident(key,l,r,p,q)
    file=search.BOX/(tag+".json")
    row=json.loads(file.read_bytes())
    assert (row["key"],row["l"],row["r"],F(row["p"]),F(row["q"]),row["depth"],row["inputs"])==(key,l,r,p,q,depth,search.run_id)
    if row["state"]=="accepted":
        return [(search.verify_box(row,True),row["system"],tag)]
    assert row["state"]=="split" and depth<24
    parts=search.children(row)
    (l0,r0,p0,q0),(l1,r1,p1,q1)=parts
    assert l0<r0 and l1<r1 and p0<q0 and p1<q1
    assert ((l0,l1,r0,r1)==(l,l,r,r) and p0==p and q0==p1 and q1==q) or (
           l0==l and r0==l1 and r1==r and (p0,q0)==(p1,q1)==(p,q))
    return [v for sub in parts for v in certify_tree(key,*sub,depth+1)]


def main():
    baseline=(H/"baseline.json").read_bytes()
    record=json.loads(baseline)
    for name,h in record["receipt_digests"].items():
        assert n.digest((H/"receipts"/name).read_bytes())==h
    with tempfile.TemporaryDirectory(prefix="levine-far-third-final-") as tmp:
        model.setup(tmp,sys.argv[1] if len(sys.argv)>1 else None)
        search.imports()
        search.run_id=n.digest(n.content(dict(baseline=n.digest(baseline),solver=n.digest(Path(search.__file__).read_bytes()),
                                               matched_rows=search.MATCH,separable=search.SEP)))
        geometry=sorted(model.geometry(),key=lambda c:(c[1],c[2],n.saved[c[0]][0],c[3],c[4]))
        assert {model.receipt(c).name for c in geometry}==record["receipt_digests"].keys()
        leaves=[];stats=Counter();accepted=[]
        for key,l,r,p,q in geometry:
            row=scan.load((key,l,r,p,q))
            a,b=model.cuts(l,r,p,q)
            assert (a,b)==(F(row["a"]),F(row["b"]))
            if a>=b:
                assert min(low_bound(q),high_bound(l,r,p))<=model.TARGET
                assert row["status"]=="analytic";stats["analytic"]+=1;continue
            if p<a:assert low_bound(a)<=model.TARGET
            if b<q:assert high_bound(l,r,b)<=model.TARGET
            if row["status"]=="native":
                lo,hi=F(row["lo"]),F(row["hi"]);assert p<=lo<=a<b<=hi<=q
                value=n.base.certify(model.matrix(key,l,r,lo,hi),model.candidates(key)[row["dual"]])
                assert value==F(row["upper"])<=model.TARGET
                leaves.append(value);stats["old_dual"]+=1
            else:
                assert row["status"]=="pending"
                result=certify_tree(key,l,r,a,b,0)
                for u,s,tag in result:
                    leaves.append(u);stats["repaired_"+s]+=1;accepted.append(tag)
                stats["repaired_roots"]+=1
        assert F(5,8)+(1-F(model.RIGHT,10000))/16==model.TARGET
        assert max(leaves)<=model.TARGET and model.native.SPARSE<model.TARGET
        out=dict(**model.identity(),complete=True,coefficient_range=["114/125","1"],
                 grid_right_exact=str(F(model.RIGHT,10000)),statistics=stats,leaf_count=len(leaves),
                 leaf_upper=str(max(leaves)),baseline=n.digest(baseline),search=search.run_id,
                 repaired_leaves=accepted,verification_driver=n.digest(Path(__file__).read_bytes()))
        n.write_json(H/"verified.json",out)
        scan.log(f"Fresh full certificate passed. {len(leaves)} non-analytic leaf bounds, greatest {max(leaves)}.")


if __name__=="__main__":main()
