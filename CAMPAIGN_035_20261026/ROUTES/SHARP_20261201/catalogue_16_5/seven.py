"""Complete rank-seven proof in small intervals with checked dual prices."""
from pathlib import Path
import argparse
import fcntl
import hashlib
import json
import subprocess
import time
import native
import high_fast
import rank6_post
from high_spool import pretty
from quotients import put
from shard import digest

def run(a):
    root=native.HERE
    work=a.work.resolve()
    work.mkdir(parents=True,exist_ok=True)
    qdata=root/"quotients/quotient-rank-7.data"
    manifest=json.loads((root/"quotients/quotient-receipts.json").read_bytes())
    qr=next(x for x in manifest["ranks"] if x["rank"]==7)
    assert manifest["pin"]==native.PIN and qr["orbits"]==37 and digest(qdata)==qr["sha256"]
    rank6_post.build(work)
    native.build(work,"catalogue_covers")
    if a.original:
        native.build(work,"catalogue_gradients")
        cpp=work/"catalogue_gradients.cpp"
        exe=work/"catalogue_gradients"
    else:
        cpp=work/"fast-seven.cpp"
        high_fast.emit(cpp,k4=a.k4)
        exe=work/"fast-seven"
        subprocess.run(["c++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
    assert 0<=a.first<=a.last<37
    original=native.source("catalogue_gradients.cpp").decode()
    for old,new in native.EDITS["catalogue_gradients"]:
        original=original.replace(old,new)
    accepted_sources={digest(cpp),hashlib.sha256(original.encode()).hexdigest()}
    for i in range(a.first,a.last+1):
        folder=root/"shards"/f"r7-{i:05d}-{i:05d}"
        folder.mkdir(exist_ok=True)
        if (folder/"receipt.json").exists():
            old=json.loads((folder/"receipt.json").read_text())
            assert old['pin']==native.PIN and old['first']==i==old['last'] and old['target']=="16/5"
            for file,h in old['files'].items():assert digest(folder/file)==h
            continue
        t=time.monotonic()
        grad=folder/"gradient.data"
        provenance=folder/"gradient-spool.json"
        if grad.exists():
            saved=json.loads(provenance.read_text())
            assert saved["first"]==i==saved["last"] and saved["pin"]==native.PIN and saved["gradient_sha256"]==digest(grad) and saved["quotient_sha256"]==qr["sha256"] and saved["gradient_source_sha256"] in accepted_sources
        else:
            partial=folder/"gradient-spool.partial"
            with partial.open("wb") as fp,(folder/"gradient-spool.log").open("wb") as log:
                subprocess.run([str(exe),str(qdata),str(i),str(i)],stdout=fp,stderr=log,check=True)
            assert partial.read_bytes().splitlines()[-1].endswith(b" post-minor cut spaces")
            partial.replace(grad)
            saved=dict(pin=native.PIN,target="16/5",rank=7,first=i,last=i,quotient_sha256=qr["sha256"],gradient_sha256=digest(grad),gradient_source_sha256=digest(cpp))
            put(provenance,pretty(saved))
        data=grad.read_bytes().splitlines()
        for row in data[:-1]:
            tag,index,alive,*basis=row.split()
            assert tag==b"C" and int(index)==i and int(alive)>0 and 7<=len(basis)<=11
        rank6_post.audit(folder,work)
        left=(folder/"exterior-pending.data").read_bytes()
        outs=subprocess.run([str(work/"catalogue_covers")],input=left,stdout=subprocess.PIPE,check=True).stdout
        put(folder/"pending-covers.data",outs)
        pending=[]
        assert len(left.splitlines())==len(outs.splitlines())
        covers=0
        for line,ans in zip(left.splitlines(),outs.splitlines()):
            _,idx,alive,*basis=line.split()
            j,p,c,n,o=map(int,ans.split())
            assert j==int(idx)==i and p==len(basis) and 0<=o<=1024*c and n>0
            covers+=c
            if o:pending.append(dict(index=j,physical_rank=p,orientations=o,basis=list(map(int,basis))))
        files=["gradient.data","gradient-spool.json","exterior-pending.data","exterior-mixtures.txt.gz","exterior-receipt.json","exterior-check.data","pending-covers.data"]
        receipt=dict(saved,post_minor=int(data[-1].split()[0]),gradient_candidates=len(data)-1,price_residuals=len(left.splitlines()),cover_sha256=digest(folder/"pending-covers.data"),unpriced_spaces=pending,physical_covers=covers,files={f:digest(folder/f) for f in files},seconds=round(time.monotonic()-t,2))
        put(folder/"receipt.json",pretty(receipt))
        print(f"r7 {i}: {len(data)-1} gradient, {len(left.splitlines())} after prices, {len(pending)} positive cut spaces, {receipt['seconds']}s",flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("first",type=int)
    p.add_argument("last",type=int)
    p.add_argument("--work",type=Path,default=native.WORK/"r7")
    p.add_argument("--original",action="store_true")
    p.add_argument("--k4",action="store_true")
    args=p.parse_args()
    with (native.HERE/"rank7-owner.lock").open("a") as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(args)
