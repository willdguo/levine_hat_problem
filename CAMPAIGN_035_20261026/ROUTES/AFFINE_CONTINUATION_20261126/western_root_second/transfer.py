"""Transfer neighboring multipliers to closed subboxes of an already failed broad box."""
import argparse
from fractions import Fraction as F
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import sys


HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
sys.dont_write_bytecode=True
for key in ("OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","VECLIB_MAXIMUM_THREADS","HIGHS_THREADS"):
    os.environ[key]="1"
sys.path.insert(0,str(ROUTE/"western_root"))
import cover


def proposals():
    dirs=(ROUTE/"wings/third/window",ROUTE/"far/third_upper_delegated",
          ROUTE/"central/western_201",HERE)
    result=[]
    for root in dirs:
        for folder in ("receipts","misses"):
            for file in (root/folder).glob("*.json"):
                h=json.loads(file.read_bytes())
                if h.get("mode")!=36 or not h.get("dual"):
                    continue
                dual=root/h["dual"]
                if not dual.is_file():
                    dual=file.parent/h["dual"]
                if dual.is_file():
                    result.append((cover.geometry(h),dual,h["dual_sha"],h.get("denominator",2**22)))
    return result


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--work",type=Path,required=True)
    ap.add_argument("--depth",type=int,default=1)
    ap.add_argument("--grid",type=int,default=2)
    ap.add_argument("--repeat",type=int,default=1)
    args=ap.parse_args()
    cover.HERE=HERE
    cover.DOMAIN=(8662,8675,F(9,16),F(5,8))
    cover.ASSIGNMENT_FILE="delegated-root-middle.json"
    cover.ASSIGNMENT_HASH="6f6c6ea958b0a1b19b47c8cfea7498e2bb68fa597c8180ae3331f9a6d6c7fb3b"
    ids=cover.initialize(args.work)
    sys.path.insert(0,str(ROUTE/"far/middle_stronger"))
    import separable
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    from functools import partial
    separable.linprog=partial(separable.linprog,options={"threads":1})
    known={}
    for iteration in range(args.repeat):
        donors=proposals()
        accepted=cover.load_rows("receipts")
        failed=cover.load_rows("misses")
        print("TRANSFER",len(failed),"failed comparisons,",len(donors),"donors",flush=True)
        for miss in sorted(failed,key=lambda h:(h["l"],F(h["p"]))):
            i=miss["index"]
            if i not in ids:
                continue
            for cell in cover.refine(cover.geometry(miss),args.depth,args.grid):
                if cell in known or not cover.model.missing(*cell,[cover.geometry(row) for row in accepted]):
                    continue
                known[cell]=True
                l,r,p,q=cell
                chosen=sorted(donors,key=lambda item:
                        abs(l+r-item[0][0]-item[0][1])/1000+
                        float(abs(p-item[0][2])+abs(q-item[0][3])))[:4]
                kind,mat=list(cover.systems(i,cell,"common-window"))[-1]
                for _,path,checksum,d in chosen:
                    data=path.read_bytes()
                    assert sha256(data).hexdigest()==checksum
                    c=cover.fit(json.loads(gzip.decompress(data)),mat)
                    bound=cover.high_precision.price(mat,c,d)
                    if bound>cover.TARGET:
                        if d!=2**22:
                            c=[[[j,round(F(z*2**22,d))] for j,z in part] for part in c]
                        d=2**22
                        bound,c,_=separable.search(mat,c,cover.TARGET)
                    if bound<=cover.TARGET:
                        assert cover.high_precision.price(mat,c,d)==bound
                        row=cover.save(i,cell,kind,bound,c,d);accepted.append(row)
                        print("PASS",i,cell,str(bound),flush=True)
                        break
                else:
                    print("NO TRANSFER",i,cell,flush=True)


if __name__=="__main__":
    main()
