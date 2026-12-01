"""Run one exact fifth-release band in the independently relocated test tree."""
import argparse
from fractions import Fraction
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import pickle
import sys
import time


SUFFIXES = {".py",".json",".gz",".zip"}
TARGET = Fraction(201,320)
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
PROFILE_HASH = "b9c77b6a419648cae1547962332be7630c6e2772e3d0f603964148911e78b74f"


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions for the proof checker.")
    sys.dont_write_bytecode=True
    for name in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[name]="1"
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder",type=Path)
    parser.add_argument("native",type=Path)
    parser.add_argument("name",choices=("central_bands","low_bands","high_bands","far_bands"))
    args=parser.parse_args()
    native=args.native.resolve()
    folder=args.folder.resolve()
    tree=folder/args.name
    for _ in range(900):
        if (native/"profiles.sha256").is_file():
            break
        time.sleep(1)
    profile=(native/"profiles.tmp").read_bytes()
    assert sha256(profile).hexdigest()==(native/"profiles.sha256").read_text().strip()==PROFILE_HASH
    exp=native/"sources_by_packet/Levine_affine_upper_bound_v1/experiments"
    sys.path.insert(0,str(exp))
    files={str(p.relative_to(folder)):sha256(p.read_bytes()).hexdigest()
           for p in sorted(tree.rglob("*")) if p.is_file() and p.suffix in SUFFIXES}
    start=time.monotonic()
    spec=importlib.util.spec_from_file_location("fresh_"+args.name,tree/"verify.py")
    verifier=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(verifier)
    result=verifier.verify(exp,pickle.loads(profile))
    assert Fraction(result["target"])==TARGET
    receipt=dict(pin=PIN,profiles=PROFILE_HASH,seconds=round(time.monotonic()-start,3),
                 files=files,result=result)
    (folder/(args.name+".result.json")).write_text(json.dumps(receipt,indent=2,default=str)+"\n")
    print(args.name,json.dumps(result,default=str),flush=True)


if __name__=="__main__":
    main()
