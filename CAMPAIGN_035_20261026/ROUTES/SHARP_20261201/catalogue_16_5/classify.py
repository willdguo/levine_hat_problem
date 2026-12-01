"""Canonicalize a set of frozen physical shard receipts and price the distinct classes."""
import argparse
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import importlib.util
from pathlib import Path
import json
import sys
import native
from quotients import put

ORIGINAL="catalogue_reference/oriented_shapes.json"
BASELINE=native.HERE.parent/"catalogue"
sys.path.insert(0,str(BASELINE))
import verify_boundary

def as_json(path,x):
    put(path,(json.dumps(x,separators=(",",":"),sort_keys=True)+"\n").encode())

def canon_module(work):
    save=work/"verify_shapes.py"
    save.write_bytes(native.source("catalogue_reference/verify_shapes.py"))
    spec=importlib.util.spec_from_file_location("pinned_shapes",save)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def key(shapes,row):
    stars,orientation=shapes.canonical(row)
    return "-".join(map(str,(*stars,orientation)))

def main():
    p=argparse.ArgumentParser()
    p.add_argument("ranks",nargs="+",type=int)
    p.add_argument("--label",required=True)
    p.add_argument("--work",type=Path,default=native.WORK)
    p.add_argument("--replay",action="store_true")
    args=p.parse_args()
    shapes=canon_module(args.work)
    threshold=Fraction(16,5)
    known={}
    for rep in json.loads(native.source(ORIGINAL))["representatives"]:
        shapes.check_value(rep)
        known[key(shapes,rep["record"])]=(Fraction(*rep["value"]),"pinned")
    boundary=json.loads((BASELINE/"boundary_prices.json").read_text())
    for rep,b in zip(boundary,verify_boundary.bank(),strict=True):
        assert rep["record"]==b["record"]
        lo,hi=verify_boundary.check(rep)
        assert lo==hi==Fraction(rep["value"])
        known[key(shapes,rep["record"])]=(hi,"boundary")
    required={}
    records=[]
    for rank in args.ranks:
        for folder in sorted((native.HERE/"shards").glob(f"r{rank}-*")):
            f=folder/("rank6-receipt.json" if rank==6 else "receipt.json")
            if not f.is_file():
                continue
            receipt=json.loads(f.read_text())
            if rank==6:
                assert receipt["threshold"]=="16/5"
                receipt.update(target=receipt["threshold"],
                               unpriced_spaces=receipt["surviving_physical_spaces"],
                               cover_sha256=receipt["files"]["pending-covers.data"])
            assert receipt["pin"]==native.PIN and receipt["target"]=="16/5"
            if "physical_raw" in receipt:
                data=(f.parent/"physical.data").read_bytes()
                digest=receipt["sha256"]
                count=receipt["physical_raw"]
            elif receipt["unpriced_spaces"]:
                recovered=json.loads((f.parent/"recovery.json").read_text())
                assert recovered["cover_sha256"]==receipt["cover_sha256"]
                data=(f.parent/"recovered.data").read_bytes()
                digest=recovered["sha256"]
                count=recovered["count"]
            else:
                required[f.parent.name]=receipt["cover_sha256"]
                continue
            assert sha256(data).hexdigest()==digest
            required[f.parent.name]=digest
            chunk=data.decode().splitlines()
            assert len(chunk)==count
            records.extend(chunk)
    assert required
    root=native.HERE/"classes";root.mkdir(exist_ok=True)
    output=root/args.label;output.mkdir(exist_ok=True)
    certs=output/"new";certs.mkdir(exist_ok=True)
    reps={}; counts=Counter()
    for row in records:
        k=key(shapes,row)
        counts[k]+=1
        if k not in reps:reps[k]=row
    as_json(output/"canonical.json",dict(shards=required,classes=[dict(key=k,row=r,num=counts[k]) for k,r in reps.items()]))
    print(f"{len(records)} records, {len(reps)} classes, {len(set(reps)-set(known))} additional representatives",flush=True)
    values=[]
    for k,row in reps.items():
        if k in known:
            hi,source=known[k]
        else:
            path=certs/(k+".json")
            if not path.exists():
                assert not args.replay,path
                import price_boundary
                c=price_boundary.price(row)
                as_json(path,c)
            c=json.loads(path.read_text())
            assert key(shapes,c["record"])==k
            lo,hi=verify_boundary.check(c)
            assert lo==hi==Fraction(c["value"])
            source="new"
        values.append(dict(key=k,row=row,count=counts[k],value=str(hi),source=source))
    hist=Counter(Fraction(v["value"]) for v in values)
    passing=sum(n for v,n in hist.items() if v>threshold)
    receipt=dict(pin=native.PIN,target="16/5",shards=required,records=len(records),classes=len(values),surviving=passing,values=values)
    as_json(output/"verified.json",receipt)
    print(f"{passing} classes survive; exact minimax histogram:",dict(sorted(hist.items(),reverse=True)),flush=True)

if __name__=="__main__":
    main()
