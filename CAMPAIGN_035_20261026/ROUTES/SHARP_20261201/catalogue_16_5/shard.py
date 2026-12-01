"""Score one inclusive, rank-local quotient interval and atomically freeze its receipts."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import time
import native
from quotients import put

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def scan(rank,first,last,work,root,prune=False):
    manifest=json.loads((root/"quotients"/"quotient-receipts.json").read_text())
    assert manifest["pin"]==native.PIN and manifest["level"]=="16/5"
    entry=next(row for row in manifest["ranks"] if row["rank"]==rank)
    quotient=root/"quotients"/entry["file"]
    assert digest(quotient)==entry["sha256"] and 0<=first<=last<entry["orbits"]
    low=rank<=5
    name="catalogue_graphs" if low else "catalogue_gradients"
    work.mkdir(parents=True,exist_ok=True)
    assert not prune or rank==5
    native.build(work,name,prune=prune)
    if not low:native.build(work,"catalogue_covers")
    out=root/"shards"/f"r{rank}-{first:05d}-{last:05d}"
    out.mkdir(parents=True,exist_ok=True)
    args=[str(quotient),str(work/"raw_weights.txt"),str(first),str(last),"15"] if low else [str(quotient),str(first),str(last)]
    start=time.monotonic()
    tmp=out/"primary.partial"
    with tmp.open("wb") as stream, (out/"native.log").open("wb") as log:
        proc=subprocess.run([str(work/name),*args],stdout=stream,stderr=log)
    data=tmp.read_bytes()
    rows=data.splitlines()
    receipt=dict(pin=native.PIN,target="16/5",quotient_sha256=entry["sha256"],rank=rank,first=first,last=last,extended_space_screen=prune)
    if low:
        m=re.search(rb"checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z",(out/"native.log").read_bytes())
        assert m and int(m[3])==len(rows) and proc.returncode==int(bool(rows))
        for row in rows:
            orientation,raw,den,*stars=map(int,row.split())
            assert raw>6*den and len(stars)>1 and 2*den==1<<len(stars)
            assert all(sum((s>>v)&1 for s in stars)==2 for v in range(15))
        final=out/"physical.data"; tmp.replace(final)
        receipt.update(physical_raw=len(rows),tested_orientations=int(m[1]),graph_candidates=int(m[2]),sha256=digest(final))
    else:
        assert proc.returncode==0 and rows
        m=re.fullmatch(rb"(\d+) post-minor cut spaces",rows[-1])
        assert m
        cover=subprocess.run([str(work/"catalogue_covers")],input=b"\n".join(rows[:-1])+b"\n" if len(rows)>1 else b"",stdout=subprocess.PIPE,check=True)
        decoded=cover.stdout.splitlines()
        assert len(decoded)==len(rows)-1
        passed=[]
        cnt=0
        for candidate,line in zip(rows[:-1],decoded):
            label,index,alive,*basis=candidate.split()
            q,p,c,n,o=map(int,line.split())
            assert label==b"C" and first<=q==int(index)<=last and p==len(basis) and int(alive)>0
            cnt+=c
            if o:passed.append(dict(index=q,physical_rank=p,orientations=o,basis=list(map(int,basis))))
        tmp.replace(out/"gradient.data")
        put(out/"covers.data",cover.stdout)
        receipt.update(post_minor=int(m[1]),gradient_candidates=len(rows)-1,physical_covers=cnt,unpriced_spaces=passed,gradient_sha256=digest(out/"gradient.data"),cover_sha256=digest(out/"covers.data"))
    receipt["seconds"]=round(time.monotonic()-start,3)
    put(out/"receipt.json",(json.dumps(receipt,indent=2)+"\n").encode())
    print(json.dumps(receipt,sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("rank",type=int);p.add_argument("first",type=int);p.add_argument("last",type=int)
    p.add_argument("--work",type=Path,default=native.WORK);p.add_argument("--root",type=Path,default=native.HERE)
    p.add_argument("--prune",action="store_true")
    a=p.parse_args()
    scan(a.rank,a.first,a.last,a.work.resolve(),a.root.resolve(),a.prune)
