"""Enumerate the quotient subspaces, checking and freezing one rank at a time."""
from pathlib import Path
from hashlib import sha256
import argparse
import json
import os
import re
import subprocess
import time
import native

def put(path,data):
    tmp=path.with_suffix(path.suffix+".tmp")
    tmp.write_bytes(data)
    os.replace(tmp,path)

WALSH=[sum(((r&v).bit_count()%2)<<(v-1) for v in range(1,16)) for r in range(16)]
FREE=[v for v in range(1,16) if v&(v-1)]
def lift(code):
    return sum(((code>>j)&1)<<(v-1) for j,v in enumerate(FREE))
LEADER=[min((lift(i)^d).bit_count() for d in WALSH) for i in range(2048)]

def verify(rank,blob,n):
    rows=set()
    for line in blob.splitlines():
        r,s,*basis=map(int,line.split())
        assert r==rank==len(basis) and tuple(basis) not in rows
        rows.add(tuple(basis))
        span=[0]
        for row in basis:
            assert 0<row<2048 and row not in span
            span.extend([row^v for v in span])
        assert s==sum(LEADER[v] for v in span) and 2*s<7*(1<<r)
    assert len(rows)==n

def run(work,output):
    native.build(work,"catalogue_quotients")
    output.mkdir(parents=True,exist_ok=True)
    manifest={"pin":native.PIN,"level":"16/5","ranks":[]}
    start=time.monotonic()
    with (work/"quotients.data").open("wb") as stream, (work/"quotients.data").open("rb") as reader:
        job=subprocess.Popen([str(work/"catalogue_quotients")],stdout=stream,stderr=subprocess.PIPE,text=True)
        with (output/"quotient.log").open("w") as log:
            for line in job.stderr:
                print(line.rstrip(),file=log,flush=True)
                match=re.fullmatch(r"Rank (\d+): (\d+) orbits, (\d+) spaces\n",line)
                if not match:continue
                rank,n,ns=map(int,match.groups())
                blob=b"".join(reader.readline() for _ in range(n))
                verify(rank,blob,n)
                name=f"quotient-rank-{rank}.data"
                put(output/name,blob)
                elapsed=round(time.monotonic()-start,2)
                manifest["ranks"].append(dict(rank=rank,orbits=n,spaces=ns,file=name,sha256=sha256(blob).hexdigest(),elapsed=elapsed))
                put(output/"quotient-receipts.json",(json.dumps(manifest,indent=2)+"\n").encode())
                print(f"rank {rank}: {n} orbits, {elapsed}s cumulative",flush=True)
        assert job.wait()==0 and not reader.read()
    assert [a["rank"] for a in manifest["ranks"]]==list(range(1,9))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--work",type=Path,default=native.WORK);p.add_argument("--output",type=Path,default=native.HERE/"quotients")
    a=p.parse_args();run(a.work.resolve(),a.output.resolve())
