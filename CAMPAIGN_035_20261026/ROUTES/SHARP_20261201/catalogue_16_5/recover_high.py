"""Recover and independently count the physical orientations in positive high-rank leaves."""
from pathlib import Path
import argparse
import json
import subprocess
import hashlib
import native
from quotients import put

def recover(shard,work):
    rank6=shard/"rank6-receipt.json"
    if rank6.exists():
        receipt=json.loads(rank6.read_text())
        assert receipt["pin"]==native.PIN and receipt["threshold"]=="16/5" and receipt["rank"]==6
        old=[dict(index=r["quotient"],physical_rank=r["physical_rank"],orientations=r["raw_orientations"],basis=r["basis"]) for r in receipt["surviving_physical_spaces"]]
        cover_sha=receipt["files"]["pending-covers.data"]
    else:
        receipt=json.loads((shard/"receipt.json").read_text())
        assert receipt["pin"]==native.PIN and receipt["target"]=="16/5" and receipt["rank"] in (6,7,8)
        old=receipt["unpriced_spaces"]
        cover_sha=receipt["cover_sha256"]
    if not old:
        return
    text=native.source("catalogue_covers.cpp").decode()
    before="        for (uint64_t sum : sums) if (160 * sum > 969 * half) ++count;"
    assert text.count(before)==1
    after="""        for (int o = 0; o < 1024; ++o) {
            if (sums[o] <= 6 * half) continue;
            ++count;
            std::cerr << o << ' ' << sums[o] << ' ' << half;
            for (int star : stars) std::cerr << ' ' << star;
            std::cerr << '\\n';
        }"""
    work.mkdir(exist_ok=True,parents=True)
    cpp=work/"recover_physical.cpp"
    exe=work/"recover_physical"
    cpp.write_text(text.replace(before,after))
    subprocess.run(["c++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
    inputs="".join("C %d 1 %s\n"%(r["index"]," ".join(map(str,r["basis"]))) for r in old)
    temp=shard/"recovered.partial"
    with temp.open("wb") as fp:
        proc=subprocess.run([str(exe)],input=inputs,text=True,stdout=subprocess.PIPE,stderr=fp,check=True)
    totals=proc.stdout.splitlines()
    assert len(totals)==len(old)
    for row,record in zip(totals,old):
        index,rank,covers,nodes,alive=map(int,row.split())
        assert index==record["index"] and rank==record["physical_rank"] and alive==record["orientations"]
    data=temp.read_bytes()
    assert len(data.splitlines())==sum(r["orientations"] for r in old)
    for line in data.splitlines():
        orient,s,h,*stars=map(int,line.split())
        assert 0<=orient<1024 and s>6*h and 2*h==1<<len(stars)
        assert all(sum((w>>i)&1 for w in stars)==2 for i in range(15))
    temp.replace(shard/"recovered.data")
    put(shard/"recovery.json",(json.dumps(dict(count=len(data.splitlines()),sha256=hashlib.sha256(data).hexdigest(),cover_sha256=cover_sha),indent=2)+"\n").encode())

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("shard",type=Path)
    p.add_argument("--work",type=Path,default=native.WORK/"recover")
    args=p.parse_args()
    recover(args.shard,args.work)
