"""Single-worker exact fork of the selected central band at a changed score premise."""
import argparse
from collections import Counter
from datetime import datetime, timezone
import fcntl
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
BUNDLE = HERE.parent / "MILESTONE_02_DRAFT/replay/central_bands"
TARGET = F(62839999, 100000000)
DONOR = F(1571, 2500)
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT = "research_checkpoints/levine_v2/affine_20261119"
EXPERIMENTS = CHECKPOINT + "/sources_by_packet/Levine_affine_upper_bound_v1/experiments"
MANIFEST = "401841745d476480102150447e8ddfa7684026514c413626dfbaabd370887b2f"
PROFILE = "912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
METHODS = {"archive":338,"paid":398,"matched":150,"kernel":11,"raw-grid":24}


def digest(data):
    return sha256(data).hexdigest()


def pinned(path, pin):
    data = path.read_bytes()
    assert digest(data)==pin,path
    return data


def atomic(path, data):
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(stream.name,path)


def dump(obj):
    return (json.dumps(obj,sort_keys=True,separators=(",",":"))+"\n").encode()


def log(msg):
    line=f"{datetime.now(timezone.utc).isoformat(timespec='seconds')} {msg}"
    print(line,flush=True)
    with (HERE/"progress.log").open("a") as stream:
        print(line,file=stream,flush=True)
        os.fsync(stream.fileno())


def setup(work):
    ex = work/"tree"/EXPERIMENTS
    root = subprocess.check_output(["git","rev-parse","--show-toplevel"],cwd=HERE,text=True).strip()
    listing = subprocess.check_output(["git","-C",root,"ls-tree","-r",PIN,"--",EXPERIMENTS],text=True)
    expected=set()
    import hashlib
    for line in listing.splitlines():
        meta,name=line.split("\t",1)
        p=work/"tree"/name
        data=p.read_bytes()
        assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==meta.split()[2],name
        expected.add(p)
    assert expected and {p for p in ex.rglob("*") if p.is_file() and "__pycache__" not in p.parts}==expected
    manifest=json.loads(pinned(BUNDLE/"MANIFEST.json",MANIFEST))
    for name,sha in manifest["files"].items():
        pinned(BUNDLE/name,sha)
    assert manifest["source_commit"]==PIN and F(manifest["target"])==DONOR
    sys.path[:0]=[str(ex),str(BUNDLE/"rows")]
    sys.dont_write_bytecode=True
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    rows={name:importlib.import_module(name) for name in ("matched_rows","kernel_count_rows","lex_counts","raw_rooted")}
    for name,mod in rows.items():pinned(Path(mod.__file__),manifest["files"][f"rows/{name}.py"])
    profiles=pickle.loads(pinned(work/"profiles.pkl",PROFILE))
    archive=json.loads(gzip.decompress(pinned(ex/manifest["source_archive"],manifest["source_archive_sha256"])))
    pack=json.loads(gzip.decompress(pinned(BUNDLE/"central_6284.json.gz",manifest["files"]["central_6284.json.gz"])))
    assert F(pack["target"])==DONOR and len(pack["leaves"])==921
    assert Counter(h["method"] for h in pack["leaves"])==METHODS and len(archive)==1536
    return native,base,rows,profiles,archive,pack


def run(args):
    assert __debug__
    for env in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","HIGHS_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[env]="1"
    native,base,rows,profiles,archive,packet=setup(args.work)
    inputs=dict(pin=PIN, packet_manifest=MANIFEST,profiles=PROFILE,old_target=str(DONOR),
                target=str(TARGET),driver_sha=digest(Path(__file__).read_bytes()))
    raw=dump(inputs)
    inputs_path=HERE/"inputs.json"
    if inputs_path.exists():assert inputs_path.read_bytes()==raw
    else:atomic(inputs_path,raw)
    identity=digest(raw)
    receipts=HERE/"receipts";receipts.mkdir(exist_ok=True)
    def box(h):
        l,r,p,q=h["box"]
        a,b,x,y=native.cover.rectangle(h["key"])
        assert a<=l<r<=b and x<=F(p)<F(q)<=y and F(h["upper"])<=DONOR
        return l,r,F(p),F(q)
    tiles=packet["leaves"];boxes=[box(h) for h in tiles]
    native.cover.check_cover(boxes,TARGET,8500,8650,allow_overlaps=True)
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    def evaluate(i):
        h=tiles[i];l,r,p,q=boxes[i];m,n=F(l,10000),F(r,10000);method=h["method"]
        if method=="paid":
            return max(F(5,8),F(17,16)-(m+p)/4)
        detail,width=archive[h["key"]][0]
        parts=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
        system=native.refined.matrix(parts,m,n,p,q,TARGET)
        if method in ("matched","kernel","raw-grid"):
            system=rows["matched_rows"].augment_native(system,detail,m,n,p,q,TARGET)
        if method in ("kernel","raw-grid"):
            system=rows["kernel_count_rows"].augment_native(system,p,q,m)
            system=rows["lex_counts"].augment(system,m,n,p,q)
        if method=="raw-grid":
            system=rows["raw_rooted"].augment(system,detail,m,n,p,q)
        cert=(archive[h["key"]][1][1] if method=="archive"
              else [packet["parts"][j] for j in packet["duals"][h["dual"]]])
        return base.certify(system,cert)
    def item(i,u):
        h=tiles[i]
        return dict(inputs=identity,index=i,key=h["key"],box=h["box"],method=h["method"],
                    donor_upper=h["upper"],upper=str(u),passes=(u<=TARGET))
    def receipt(i):
        return receipts/f"{i:03d}.json"
    def read(i):
        row=json.loads(receipt(i).read_bytes())
        assert row==item(i,F(row["upper"]))
        return row

    order=sorted(range(len(tiles)),key=lambda i:(tiles[i]["method"]!="paid",boxes[i][:2],
                str(archive[tiles[i]["key"]][0]),boxes[i][2],boxes[i][3]))
    done=0;passed=0;label="reprice" if args.fresh else "scan"
    log(f"Starting {label} at S={TARGET} on the original 921-leaf cover.")
    for i in order:
        path=receipt(i)
        old=read(i) if path.exists() else None
        if old is None or args.fresh:
            row=item(i,evaluate(i))
            if old is not None:assert row==old,(i,row,old)
            else:atomic(path,dump(row))
        else:row=old
        done+=1;passed+=int(row["passes"])
        if done%100==0 or (done>=400 and done%50==0) or done==len(order):
            log(f"{label} {done}/921 exact decisions; {passed} pass.")
    decisions=[read(i) for i in range(len(tiles))]
    good=[boxes[i] for i,r in enumerate(decisions) if r["passes"]]
    holes=[r for r in decisions if not r["passes"]]
    # The individual pass requirement is stronger than a possible overlap cover.
    if not holes:native.cover.check_cover(good,TARGET,8500,8650,allow_overlaps=True)
    worst=max(decisions,key=lambda r:F(r["upper"]))
    summary=dict(**inputs,identity=identity,complete=(not holes),total_leaves=len(tiles),
                 passes=len(good),methods=dict(Counter(r["method"] for r in decisions)),
                 maximum=worst["upper"],limiting_leaf=worst,unresolved=holes,
                 receipt_collection_sha=digest(b"".join(receipt(i).read_bytes() for i in range(len(tiles)))))
    path=HERE/"summary.json"
    if path.exists():assert json.loads(path.read_bytes())==summary
    else:atomic(path,dump(summary))
    log(f"Done, {len(good)}/921; largest {worst['upper']} on {worst['box']}.")


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--work",type=Path,required=True,help="Immutable native git tree and SHA-checked baseline profiles")
    parser.add_argument("--fresh",action="store_true",help="Recompute rather than reuse this target's existing leaf receipts")
    opts=parser.parse_args()
    with (HERE/"worker.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(opts)
