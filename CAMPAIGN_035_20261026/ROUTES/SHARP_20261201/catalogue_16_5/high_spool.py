"""Restartable rank-local high scan. Each physical cover reply binds to its exact input."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time
import native
from quotients import put
from shard import digest

def binary_hash(raw):
    return hashlib.sha256(raw).hexdigest()

def pretty(obj):
    return (json.dumps(obj,indent=2,sort_keys=True)+"\n").encode()

def run(a):
    first,last,rank=a.first,a.last,a.rank
    work=a.work.resolve()
    root=a.root.resolve()
    out=root/"shards"/f"r{rank}-{first:05d}-{last:05d}"
    out.mkdir(parents=True,exist_ok=True)
    work.mkdir(parents=True,exist_ok=True)
    manifest=json.loads((root/"quotients"/"quotient-receipts.json").read_text())
    assert manifest["pin"]==native.PIN and manifest["level"]=="16/5"
    entry=next(r for r in manifest["ranks"] if r["rank"]==rank)
    qfile=root/"quotients"/entry["file"]
    assert rank in (6,7,8) and 0<=first<=last<entry["orbits"] and digest(qfile)==entry["sha256"]
    native.build(work,"catalogue_gradients")
    gradient_source=work/"catalogue_gradients.cpp"
    gradient_exe=work/"catalogue_gradients"
    if a.gradient_source:
        gradient_source=a.gradient_source.resolve()
        gradient_exe=work/"custom_gradient"
        subprocess.run(["c++","-O3","-std=c++17",str(gradient_source),"-o",str(gradient_exe)],check=True)
    common=dict(pin=native.PIN,target="16/5",rank=rank,first=first,last=last,quotient_sha256=entry["sha256"],gradient_source_sha256=digest(gradient_source))
    receipt_path=out/"gradient-spool.json"
    gradient=out/"gradient.data"
    if receipt_path.exists():
        frozen=json.loads(receipt_path.read_text())
        assert all(frozen[k]==v for k,v in common.items()) and digest(gradient)==frozen["gradient_sha256"]
    else:
        if a.adopt:
            assert a.expected_sha256 and digest(a.adopt)==a.expected_sha256
            data=a.adopt.read_bytes()
        else:
            with (out/"gradient-spool.partial").open("wb") as tmp,(out/"gradient-spool.log").open("wb") as log:
                subprocess.run([str(gradient_exe),str(qfile),str(first),str(last)],stdout=tmp,stderr=log,check=True)
            data=(out/"gradient-spool.partial").read_bytes()
        rows=data.splitlines()
        result=re.fullmatch(rb"(\d+) post-minor cut spaces",rows[-1])
        assert result
        for row in rows[:-1]:
            label,index,alive,*basis=row.split()
            assert label==b"C" and first<=int(index)<=last and int(alive)>0 and len(basis) in range(rank,rank+5)
        frozen=dict(common,gradient_sha256=binary_hash(data),post_minor=int(result[1]),gradient_candidates=len(rows)-1)
        put(gradient,data)
        put(receipt_path,pretty(frozen))
    if a.freeze_only:return
    rows=gradient.read_bytes().splitlines()[:-1]
    cpp=work/"spool_covers.cpp"
    text=native.source("catalogue_covers.cpp").decode()
    for before,after in native.EDITS["catalogue_covers"]:
        assert text.count(before)==1
        text=text.replace(before,after)
    before="<< result.survivors << '\\n';"
    assert text.count(before)==1
    cpp.write_text(text.replace(before,"<< result.survivors << std::endl;"))
    exe=work/"spool_covers"
    subprocess.run(["c++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
    context=dict(frozen,cover_source_sha256=digest(cpp))
    spool=out/"covers-spool.jsonl"
    header=out/"covers-spool-context.json"
    if header.exists():assert json.loads(header.read_text())==context
    else:
        assert not spool.exists()
        put(header,pretty(context))
    raw=spool.read_bytes() if spool.exists() else b""
    if raw and not raw.endswith(b"\n"):
        raw=raw[:raw.rfind(b"\n")+1]
        put(spool,raw)
    answers=[]
    def validate(i,source,got):
        label,q,alive,*basis=source.split()
        index,p,n,visited,survivors=map(int,got.split())
        assert label==b"C" and int(q)==index and len(basis)==p and 0<=i<len(rows)
        assert n>=0 and visited>0 and 0<=survivors<=1024*n
    for i,line in enumerate(raw.splitlines()):
        saved=json.loads(line)
        expected=binary_hash(rows[i])
        assert saved["i"]==i and saved["src"]==expected
        reply=saved["out"].encode()
        validate(i,rows[i],reply)
        answers.append(reply)
    start=time.monotonic()
    proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
    try:
        with spool.open("ab") as fp:
            for i in range(len(answers),len(rows)):
                proc.stdin.write(rows[i]+b"\n");proc.stdin.flush()
                reply=proc.stdout.readline().rstrip(b"\n")
                validate(i,rows[i],reply)
                record=dict(i=i,src=binary_hash(rows[i]),out=reply.decode())
                fp.write((json.dumps(record,separators=(",",":"))+"\n").encode());fp.flush()
                answers.append(reply)
        proc.stdin.close()
        assert proc.wait()==0
    finally:
        if proc.poll() is None:
            proc.terminate()
            proc.wait()
    cover_bytes=b"".join(row+b"\n" for row in answers)
    put(out/"covers.data",cover_bytes)
    pending=[]
    cnt=0
    for src,reply in zip(rows,answers,strict=True):
        _,_,_,*basis=src.split()
        index,p,c,n,o=map(int,reply.split())
        cnt+=c
        if o:pending.append(dict(index=index,physical_rank=p,orientations=o,basis=list(map(int,basis))))
    receipt=dict(context,physical_covers=cnt,unpriced_spaces=pending,cover_sha256=binary_hash(cover_bytes),cover_seconds_this_invocation=round(time.monotonic()-start,3))
    put(out/"receipt.json",pretty(receipt))
    print(f"Certified {len(answers)} cut spaces; {len(pending)} require signed-price recovery.",flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("rank",type=int);p.add_argument("first",type=int);p.add_argument("last",type=int)
    p.add_argument("--work",type=Path,default=native.WORK/"spool")
    p.add_argument("--root",type=Path,default=native.HERE)
    p.add_argument("--gradient-source",type=Path,help="Separate proof-justified gradient implementation, fingerprinted in the receipt")
    p.add_argument("--adopt",type=Path,help="Earlier complete native output with an external exact expected digest")
    p.add_argument("--expected-sha256")
    p.add_argument("--freeze-only",action="store_true")
    args=p.parse_args()
    run(args)
