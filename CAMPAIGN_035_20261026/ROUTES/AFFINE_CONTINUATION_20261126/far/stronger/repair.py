"""Repair the failed original leaf systems by exact dual checking and subdivision."""
import argparse
from fractions import Fraction as F
from functools import partial
import gzip
import json
from multiprocessing import get_context
import os
from pathlib import Path
import tempfile
import warnings

import far_model as model

HERE=model.HERE
TREE=HERE/"repairs"


def location(key,l,r,p,q):
    return TREE/(model.digest(model.content([key,l,r,str(p),str(q)]))[:25]+".json")


def write_dual(path, dual):
    data=gzip.compress(model.content(dual),mtime=0)
    name=path.with_suffix(".dual.json.gz")
    with tempfile.NamedTemporaryFile(dir=TREE,delete=False) as f:
        f.write(data)
        f.flush()
        os.fsync(f.fileno())
    os.replace(f.name,name)
    return name.name,model.digest(data)


def attempt(key,l,r,p,q,density_depth=0,coefficient_depth=0):
    path=location(key,l,r,p,q)
    reference=dict(source=key,l=l,r=r,p=str(p),q=str(q),inputs=run_id)
    if path.is_file():
        row=json.loads(path.read_bytes())
        assert all(row[k]==v for k,v in reference.items())
        if row["state"]=="pass" and row["method"]=="discovered":
            data=(TREE/row["dual"]).read_bytes()
            assert model.digest(data)==row["dual_sha256"]
        return row
    mat=model.matrix(key,l,r,p,q)
    try:
        old=model.old_bound(key,mat)
    except (AssertionError,IndexError):
        old=None
    row={**reference,"old_dual_upper":str(old) if old is not None else None}
    if old is not None and old<=model.TARGET:
        row.update(state="pass",method="archive",upper=str(old))
    else:
        # The old multipliers are only a candidate. Integer certification of a
        # new nonnegative dual is the sole LP acceptance criterion.
        candidate=model.base.discover(mat)
        upper=model.base.certify(mat,candidate)
        row["discovered_upper"]=str(upper)
        if upper<=model.TARGET:
            filename,checksum=write_dual(path,candidate)
            row.update(state="pass",method="discovered",upper=str(upper),dual=filename,dual_sha256=checksum)
        elif density_depth<3 or coefficient_depth<2 and r-l>=2:
            if coefficient_depth<2 and r-l>=2 and density_depth==coefficient_depth+1:
                h=(l+r)//2
                children=[(l,h,p,q),(h,r,p,q)]
                dd,md=density_depth,coefficient_depth+1
            elif density_depth<3:
                h=(p+q)/2
                children=[(l,r,p,h),(l,r,h,q)]
                dd,md=density_depth+1,coefficient_depth
            else:
                h=(l+r)//2
                children=[(l,h,p,q),(h,r,p,q)]
                dd,md=density_depth,coefficient_depth+1
            child_rows=[attempt(key,*sub,dd,md) for sub in children]
            row.update(state="split",children=[location(key,*sub).name for sub in children],
                       complete=all(x["state"]=="pass" or x.get("complete",False) for x in child_rows))
        else:
            row.update(state="pending")
    model.write_json(path,row)
    return row


def run_root(x):
    return attempt(x["source"],x["l"],x["r"],F(x["a"]),F(x["b"]))


def replay_tree(key,l,r,p,q):
    path=location(key,l,r,p,q)
    row=json.loads(path.read_bytes())
    assert (row["source"],row["l"],row["r"],F(row["p"]),F(row["q"]),row["inputs"])==(key,l,r,p,q,run_id)
    if row["state"]=="split":
        children=[json.loads((TREE/name).read_bytes()) for name in row["children"]]
        rects=[(c["l"],c["r"],F(c["p"]),F(c["q"])) for c in children]
        assert len(rects)==2
        a,b=rects
        assert ((a[0]==l and a[1]==b[0] and b[1]==r and a[2:]==b[2:]==(p,q)) or
                (a[:2]==b[:2]==(l,r) and a[2]==p and a[3]==b[2] and b[3]==q))
        assert all(c[0]<c[1] and c[2]<c[3] for c in rects)
        return [v for c in rects for v in replay_tree(key,*c)]
    if row["state"]=="pending":return [None]
    assert row["state"]=="pass" and row["method"] in ("archive","discovered")
    mat=model.matrix(key,l,r,p,q)
    if row["method"]=="discovered":
        data=(TREE/row["dual"]).read_bytes()
        assert model.digest(data)==row["dual_sha256"]
        upper=model.base.certify(mat,json.loads(gzip.decompress(data)))
    else:
        upper=model.old_bound(key,mat)
    assert upper==F(row["upper"])<=model.TARGET
    return [str(upper)]


def replay_root(row):
    return replay_tree(row["source"],row["l"],row["r"],F(row["a"]),F(row["b"]))


def main():
    global run_id
    parser=argparse.ArgumentParser()
    parser.add_argument("profiles",nargs="?")
    parser.add_argument("--replay",action="store_true")
    args=parser.parse_args()
    TREE.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="far-6284-repair-") as temp:
        model.get_inputs(temp,args.profiles)
        import scipy.optimize
        scipy.optimize.linprog=partial(scipy.optimize.linprog,options={"threads":1})
        warnings.filterwarnings("ignore",message="Unrecognized options detected.*threads")
        raw=(HERE/"baseline.json").read_bytes()
        baseline=json.loads(raw)
        assert all(baseline[k]==v for k,v in model.inputs_id().items())
        roots=baseline["pending"]
        run_id=model.digest(model.content(dict(base=model.digest(raw),repair=model.digest(Path(__file__).read_bytes()))))
        roots.sort(key=lambda x:(x["l"]!=9440,x["l"],F(x["a"])))
        if not args.replay:
            with get_context("fork").Pool(2) as pool:
                for row in pool.imap_unordered(run_root,roots):
                    print("Repaired root",row["source"],row["l"],row["r"],row["state"],row.get("upper",row.get("complete")),flush=True)
        with get_context("fork").Pool(2) as pool:
            all_bounds=[x for batch in pool.imap_unordered(replay_root,roots) for x in batch]
        known=[F(x) for x in all_bounds if x is not None]
        complete=len(known)==len(all_bounds)
        result=dict(inputs=run_id,complete=complete,roots=len(roots),repair_leaves=len(all_bounds),
                    pending_leaves=len(all_bounds)-len(known),replayed_max=str(max(known)) if known else None,
                    model=model.inputs_id(),baseline_sha256=model.digest(raw))
        model.write_json(HERE/"repair_summary.json",result)
        print(json.dumps(result),flush=True)


if __name__=="__main__":
    main()
