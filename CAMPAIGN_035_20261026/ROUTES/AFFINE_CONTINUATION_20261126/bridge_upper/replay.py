"""Exact changed-premise replay of the 847-leaf November 26 upper wing."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import time
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "MILESTONE_02_DRAFT/replay/upper_bands"
OLD = F(1571, 2500)
TARGET = F(62839999, 100000000)
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
REL = "research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments"
CORE = "6dc60cec58085056f229d270e2cd54ebb67bb1576aeef9280aed5fd883c32859"
PROFILE = "912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"

def sha(data):
    return hashlib.sha256(data).hexdigest()

def jsonbytes(x):
    return (json.dumps(x, sort_keys=True, separators=(",", ":"))+"\n").encode()

def atomic(path, x):
    tmp = path.with_suffix(".incomplete")
    tmp.write_bytes(jsonbytes(x))
    tmp.replace(path)

def setup(work):
    if not __debug__: raise RuntimeError("Assertions must be enabled.")
    sys.dont_write_bytecode = True
    for name in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
        os.environ[name] = "1"
    assert sha((BASE / "verify.py").read_bytes()) == CORE
    spec = importlib.util.spec_from_file_location("old_upper_replay", BASE / "verify.py")
    old = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(old)
    assert old.TARGET == OLD
    old.TARGET = TARGET  # _rich_system passes this to the matched-density construction.
    repo = subprocess.check_output(["git","rev-parse","--show-toplevel"],text=True,cwd=HERE).strip()
    listing = subprocess.check_output(["git","-C",repo,"ls-tree","-r",PIN,"--",REL],text=True)
    files = set()
    for line in listing.splitlines():
        prefix, name = line.split("\t",1)
        filename = work / "tree" / name
        data = filename.read_bytes()
        assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest() == prefix.split()[-1], name
        files.add(filename)
    ex = (work / "tree" / REL).resolve()
    assert {p for p in ex.rglob("*") if p.is_file() and "__pycache__" not in p.parts} == files
    sys.path.insert(0,str(ex))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for m in (native,base,native.refined,native.cover):
        assert Path(m.__file__).resolve().parent == ex
    profile_bytes = (work / "profiles.pkl").read_bytes()
    assert sha(profile_bytes) == PROFILE
    profiles = pickle.loads(profile_bytes)
    archive_bytes = (ex / old.ARCHIVE_NAME).read_bytes()
    assert sha(archive_bytes) == old.ARCHIVE_SHA256
    archive = json.loads(gzip.decompress(archive_bytes))
    assert len(archive) == 590
    assert sha((BASE / "certificates.zip").read_bytes()) == old.CERTIFICATE_SHA256
    return old,native,base,np,profiles,archive

def moved(x):
    delta=4*(OLD-TARGET)
    # The previous analytic cutoffs attained the old threshold exactly.
    if x == F(637,1250): return x-delta
    if x in (F(8639,10000),F(2141,2500)): return x+delta
    return x

def main(work, fresh):
    old,native,base,np,profiles,archive=setup(work)
    with ZipFile(BASE / "certificates.zip") as bundle:
        meta=json.loads(bundle.read("leaves.json"))
        leaves=meta["leaves"]
        assert F(meta["target"])==OLD and meta["selection_sha256"]==old.SELECTION_SHA256
        assert len(leaves)==847 and Counter(v["method"] for v in leaves)==old.COUNTS
        for name, digest in meta["helpers"].items():
            assert sha((BASE / name).read_bytes())==digest
        old_points=sorted({F(v[field]) for v in leaves for field in ("p","q")})
        new_points=list(map(moved,old_points))
        assert new_points[0]==F(1,2) and new_points[-1]==1 and all(a<b for a,b in zip(new_points,new_points[1:]))
        boxes=[]
        for v in leaves:
            key=v["key"];l,r=v["l"],v["r"];p,q=moved(F(v["p"])),moved(F(v["q"]))
            ll,rr,pp,qq=native.cover.rectangle(key)
            assert ll<=l<r<=rr and pp<=p<q<=qq,(key,p,q)
            boxes.append((l,r,p,q))
        native.cover.check_cover(boxes,TARGET,8650,8900,allow_overlaps=True)
        manifest=dict(pin=PIN,archive=old.ARCHIVE_SHA256,packet=old.CERTIFICATE_SHA256,selection=old.SELECTION_SHA256,
                      profile=PROFILE,helpers=meta["helpers"],old_core=CORE,target=str(TARGET),previous_target=str(OLD),
                      moved=[[str(x),str(moved(x))] for x in old_points if moved(x)!=x],
                      count=len(boxes),runner=sha(Path(__file__).read_bytes()))
        fp=HERE/"inputs.json"
        if fp.exists():assert fp.read_bytes()==jsonbytes(manifest)
        else:atomic(fp,manifest)
        fingerprint=sha(fp.read_bytes())
        dest=HERE/("fresh.jsonl" if fresh else "receipts.jsonl")
        records={}
        if dest.exists():
            data=dest.read_bytes()
            if data and not data.endswith(b"\n"):
                i=data.rfind(b"\n")+1
                (HERE/("partial-"+sha(data[i:])[:16]+".bin")).write_bytes(data[i:])
                with dest.open("r+b") as handle:handle.truncate(i)
                data=data[:i]
            for line in data.splitlines():
                rec=json.loads(line); i=rec["index"]; l,r,p,q=boxes[i];v=leaves[i]
                assert rec["inputs"]==fingerprint and rec["box"]==[l,r,str(p),str(q)]
                assert rec["key"]==v["key"] and rec["method"]==v["method"] and rec["pass"]==(F(rec["upper"])<=TARGET)
                assert i not in records;records[i]=rec
        @lru_cache(maxsize=3)
        def context(l,r,mode,width):
            return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
        def bounds(i):
            v=leaves[i]; key=v["key"];method=v["method"];l,r,p,q=boxes[i]
            if method in ("paid","thin"):
                value,preferred=old._analytic(l,p,q)
                assert method==preferred and "dual" not in v
                return value
            om,ow=archive[key][0]
            mode=v.get("mode",om);width=F(v.get("width",ow))
            assert (mode,width)==(om,F(ow)) or (mode,width)==(36,F(1,250))
            m,n=F(l,10000),F(r,10000)
            prepared=context(l,r,mode,width)
            selected=native.refined.rows_at(prepared,profiles[2],m,n,p,q,TARGET)
            system=native.refined.matrix(selected,m,n,p,q,TARGET)
            if method=="matched":system=old.matched_rows.augment_native(system,mode,m,n,p,q,TARGET)
            elif method in ("rich","density"):
                system=old._rich_system(system,mode,m,n,p,q,base,np)
                if method=="density":system=old.density_rows.augment(system,m,n,p,q,old.lex_rows)
            else:assert method in ("native","archive")
            if method=="archive":
                assert archive[key][1][0]=="dual" and "dual" not in v
                dual=archive[key][1][1]
            else:
                d=v["dual"]; raw=bundle.read("duals/"+d+".json.gz");assert sha(raw)==d
                dual=json.loads(gzip.decompress(raw))
            return base.certify(system,dual)
        def order(i):
            v=leaves[i];key=v["key"];l,r,p,q=boxes[i];om,ow=archive[key][0]
            return (v["method"] not in ("thin","paid"), (l,r)!=(8668,8671),l,r,v.get("mode",om),str(v.get("width",ow)),p,q)
        for i in sorted(range(len(leaves)),key=order):
            if i in records:continue
            v=leaves[i];l,r,p,q=boxes[i];upper=bounds(i)
            rec=dict(index=i,key=v["key"],method=v["method"],box=[l,r,str(p),str(q)],old_upper=v["upper"],upper=str(upper),
                     inputs=fingerprint,**{"pass":upper<=TARGET})
            with dest.open("ab") as out:
                out.write(jsonbytes(rec));out.flush();os.fsync(out.fileno())
            records[i]=rec
            if not rec["pass"] or i==218 or len(records)%50==0:
                print(f"{len(records)}/847 index {i} {v['method']} upper {upper} pass={rec['pass']}",flush=True)
        assert len(records)==847
        failures=[records[i] for i in sorted(records) if not records[i]["pass"]]
        numerical=[x for x in records.values() if x["method"] not in ("thin","paid")]
        worst=max(numerical,key=lambda v:F(v["upper"]))
        summary=dict(manifest_sha256=fingerprint,receipts_sha256=sha(dest.read_bytes()),count=847,
                     complete=not failures,target=str(TARGET),domain=["173/200","89/100"],counts=dict(old.COUNTS),
                     worst_numerical=worst,failures=failures,max_upper=str(max(F(v["upper"]) for v in records.values())))
        atomic(HERE/("fresh-summary.json" if fresh else "summary.json"),summary)
        print(f"Terminal: {len(records)-len(failures)}/847 pass; worst numerical {worst['index']}: {worst['upper']}",flush=True)
        return not failures

if __name__=="__main__":
    parser=argparse.ArgumentParser();parser.add_argument("--work",type=Path,required=True)
    parser.add_argument("--fresh",action="store_true",help="use a separate set of exact price receipts")
    args=parser.parse_args();sys.exit(0 if main(args.work.resolve(),args.fresh) else 2)
