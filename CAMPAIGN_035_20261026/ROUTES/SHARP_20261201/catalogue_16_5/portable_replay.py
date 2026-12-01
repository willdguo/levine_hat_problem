"""Literal finite raw catalogue: independent stored-price and native regeneration entry points."""
import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
ROOT=HERE if (HERE/"native.py").exists() else HERE/"catalogue_16_5"
sys.path.insert(0,str(ROOT))
import native
import high_fast
import quotients
import recover_high

def sh(data):return hashlib.sha256(data).hexdigest()
def rd(path):return json.loads(path.read_bytes())
def same(a,b):assert a.read_bytes()==b.read_bytes(),(a,b)
def run(command):subprocess.run([str(x) for x in command],check=True,cwd=ROOT)

def stored(work):
    frozen=(ROOT/"complete.json").read_bytes()
    price_orig=(ROOT/"high-price-replay.json").read_bytes()
    run([sys.executable,"-B",ROOT/"replay_prices.py","--work",work/"checker"])
    assert price_orig==(ROOT/"high-price-replay.json").read_bytes()
    run([sys.executable,"-B",ROOT.parent/"catalogue/verify_structure.py"])
    run([sys.executable,"-B",ROOT/"verify_complete.py"])
    assert frozen==(ROOT/"complete.json").read_bytes()
    run([sys.executable,"-B",ROOT/"triangle_structure.py",ROOT/"classes/through-four/verified.json"])
    run([sys.executable,"-B",ROOT/"book_shapes.py"])
    run([sys.executable,"-B",ROOT/"check_collision.py"])

def native_stage(stage,work):
    q=rd(ROOT/"quotients/quotient-receipts.json")
    if stage=="quotients":
        path=work/"fresh-quotients"
        quotients.run(work/"qbin",path)
        for r in q['ranks']:same(path/r['file'],ROOT/"quotients"/r['file'])
        return
    if stage=="low":
        native.build(work,"catalogue_graphs")
        for rank in range(1,6):
            row=q['ranks'][rank-1]
            qfile=ROOT/"quotients"/row["file"]
            assert sh(qfile.read_bytes())==row["sha256"]
            for p in sorted((ROOT/"shards").glob(f"r{rank}-*/receipt.json")):
                r=rd(p)
                t=subprocess.run([str(work/"catalogue_graphs"),str(qfile),str(work/"raw_weights.txt"),str(r["first"]),str(r["last"]),"15"],capture_output=True)
                assert t.returncode==int(bool(t.stdout)) and t.stdout==(p.parent/"physical.data").read_bytes()
                m=re.search(rb"checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z",t.stderr)
                assert m and (int(m[1]),int(m[2]),int(m[3]))==(r["tested_orientations"],r["graph_candidates"],r["physical_raw"])
        return
    if stage in ("rank6","rank7"):
        rank=6 if stage=="rank6" else 7
        qfile=ROOT/"quotients"/q["ranks"][rank-1]["file"]
        assert sh(qfile.read_bytes())==q["ranks"][rank-1]["sha256"]
        if rank==6:
            native.build(work,"catalogue_gradients")
            exe=work/"catalogue_gradients"
        else:
            cpp=work/"rank7.cpp";high_fast.emit(cpp,k4=True);exe=work/"rank7"
            run(["c++","-std=c++17","-O3",cpp,"-o",exe])
        name="rank6-receipt.json" if rank==6 else "receipt.json"
        for p in sorted((ROOT/"shards").glob(f"r{rank}-*/{name}")):
            r=rd(p)
            out=subprocess.check_output([str(exe),str(qfile),str(r["first"]),str(r["last"])])
            assert out==(p.parent/"gradient.data").read_bytes()
            print(stage,r["first"],r["last"],flush=True)
        return
    assert stage=="physical"
    native.build(work,"catalogue_covers")
    for rank in (6,7):
        name="rank6-receipt.json" if rank==6 else "receipt.json"
        for p in sorted((ROOT/"shards").glob(f"r{rank}-*/{name}")):
            inputs=(p.parent/"exterior-pending.data").read_bytes()
            out=subprocess.run([str(work/"catalogue_covers")],input=inputs,capture_output=True,check=True).stdout
            assert out==(p.parent/"pending-covers.data").read_bytes()
    orig=ROOT/"shards/r6-00240-00255"
    isolated=work/"recovery";isolated.mkdir(exist_ok=True)
    (isolated/"rank6-receipt.json").write_bytes((orig/"rank6-receipt.json").read_bytes())
    recover_high.recover(isolated,work/"recover")
    same(isolated/"recovered.data",orig/"recovered.data")

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repo",type=Path,required=True,help="checkout containing the pinned commit")
    p.add_argument("--work",type=Path,help="temporary compiler and replay output")
    p.add_argument("stage",nargs="?",default="stored",choices=["stored","full","quotients","low","rank6","rank7","physical"])
    a=p.parse_args()
    assert __debug__
    os.environ["LEVINE_PINNED_REPO"]=str(a.repo.resolve())
    subprocess.run(["git","-C",str(a.repo),"cat-file","-e",native.PIN+"^{commit}"],check=True)
    with TemporaryDirectory(prefix="levine-sharp-proof-") as temp:
        work=a.work.resolve() if a.work else Path(temp)
        work.mkdir(parents=True,exist_ok=True)
        if a.stage=="stored":stored(work)
        elif a.stage=="full":
            for stage in ("quotients","low","rank6","rank7","physical"):
                native_stage(stage,work)
            stored(work)
        else:native_stage(a.stage,work)
    print("Verified",a.stage,"at 16/5",flush=True)
if __name__=="__main__":main()
