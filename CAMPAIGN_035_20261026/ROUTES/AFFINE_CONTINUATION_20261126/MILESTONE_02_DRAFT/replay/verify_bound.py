"""Replay the packed stronger-bound certificates against the original pinned source."""
import argparse
import concurrent.futures
from fractions import Fraction
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import pickle
import shutil
import subprocess
import sys
import tempfile

ROOT=Path(__file__).resolve().parent
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT="research_checkpoints/levine_v2/affine_20261119"
PACKET="sources_by_packet/Levine_affine_upper_bound_v1/experiments"
SOURCE_MANIFEST="109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
TARGET=Fraction(1571,2500)
BANDS=("central_bands","upper_bands","far_bands")

def sha(data):
    return hashlib.sha256(data).hexdigest()

def prepare(repo,work):
    with tempfile.TemporaryFile() as archive:
        subprocess.run(["git","archive",PIN+":"+CHECKPOINT],cwd=repo,stdout=archive,check=True)
        archive.seek(0)
        subprocess.run(["tar","-xf","-","-C",str(work)],stdin=archive,check=True)
    manifest=(work/"SHA256SUMS.json").read_bytes()
    assert sha(manifest)==SOURCE_MANIFEST
    items=json.loads(manifest)
    assert len(items)==357
    for name,digest in items.items():
        assert sha((work/name).read_bytes())==digest,name
    ex=work/PACKET
    sys.path.insert(0,str(ex))
    import r26_conditional_verify as base
    import r26_dense_asymmetric as asymmetric
    raw,marks=base.global_lp.setup()
    profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
    data=pickle.dumps(profiles,protocol=5)
    (work/"profiles.tmp").write_bytes(data)
    return sha(data)

def child(name,work,digest):
    ex=work/PACKET
    sys.path.insert(0,str(ex))
    data=(work/"profiles.tmp").read_bytes()
    assert sha(data)==digest
    profiles=pickle.loads(data)
    path=ROOT/name/"verify.py"
    spec=importlib.util.spec_from_file_location("packed_"+name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    result=module.verify(ex,profiles)
    print(name,json.dumps(result,default=str),flush=True)

def main():
    if not __debug__:raise RuntimeError("Run with assertions enabled.")
    for key in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[key]="1"
    sys.dont_write_bytecode=True
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo",type=Path,default=Path.cwd())
    parser.add_argument("--jobs",type=int,choices=(1,2,3),default=1)
    parser.add_argument("--band",choices=BANDS)
    parser.add_argument("--work",type=Path)
    parser.add_argument("--profile-sha256")
    args=parser.parse_args()
    if args.band:
        if args.work is None or args.profile_sha256 is None:parser.error("A replay child needs the fresh profile file and digest.")
        child(args.band,args.work,args.profile_sha256)
        return
    with tempfile.TemporaryDirectory(prefix="levine-replay-") as temp:
        work=Path(temp)
        scalar=work/"scalar-replay"
        shutil.copytree(ROOT/"scalar",scalar)
        for name in ("marked_middle.py","sharp_marked_large.py"):
            subprocess.run([sys.executable,"-B",str(scalar/name)],check=True)
        digest=prepare(args.repo.resolve(),work)
        def launch(band):
            subprocess.run([sys.executable,"-B",str(Path(__file__).resolve()),"--band",band,
                            "--work",str(work),"--profile-sha256",digest],check=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            list(pool.map(launch,BANDS))
    assert (5+TARGET)/16==Fraction(14071,40000)
    print("All three band verifiers passed. Probability upper bound", (5+TARGET)/16)
if __name__=="__main__":main()
