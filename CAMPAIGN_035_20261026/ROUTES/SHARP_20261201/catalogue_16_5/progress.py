"""Verify interval and digest linkage in the sharp census and enumerate all current holes."""
from collections import Counter
from fractions import Fraction
import argparse
import hashlib
import json
from pathlib import Path
import native

def read(p):
    return json.loads(p.read_bytes())

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def intervals(ids):
    result=[]
    for k in sorted(ids):
        if not result or k>result[-1][1]+1:result.append([k,k])
        else:result[-1][1]=k
    return result

def summary(root):
    q=read(root/"quotients/quotient-receipts.json")
    assert q["pin"]==native.PIN and q["level"]=="16/5"
    result={}
    for entry in q["ranks"][:7]:
        r=entry["rank"]
        assert sha(root/"quotients"/entry["file"])==entry["sha256"]
        covered=set();residual=Counter();raw=0;highrows=0
        for path in sorted((root/"shards").glob(f"r{r}-*")):
            link=path/("rank6-receipt.json" if r==6 else "receipt.json")
            if not link.exists():continue
            cert=read(link)
            assert cert["pin"]==native.PIN and cert.get("target",cert.get("threshold"))=="16/5" and cert["rank"]==r
            ids=set(range(cert["first"],cert["last"]+1))
            assert ids and not ids&covered and max(ids)<entry["orbits"] and min(ids)>=0
            covered|=ids
            if r<=5:
                assert sha(path/"physical.data")==cert["sha256"] and cert["quotient_sha256"]==entry["sha256"]
                raw+=cert["physical_raw"]
            else:
                assert all(sha(path/f)==h for f,h in cert["files"].items())
                highrows+=cert["gradient_candidates"]
                bad=cert["surviving_physical_spaces"] if r==6 else cert["unpriced_spaces"]
                if bad:residual[path.name]=len(bad)
        result[r]=dict(covered=len(covered),total=entry["orbits"],missing=intervals(set(range(entry["orbits"]))-covered),preliminary_raw=raw,gradient_candidates=highrows,unpriced=residual)
    lowfiles=[root/"classes/through-four/verified.json",root/"classes/rank-five/verified.json"]
    low={}
    all_keys=set()
    for file in lowfiles:
        if not file.is_file():continue
        v=read(file)
        for row in v["values"]:
            assert row["key"] not in all_keys
            all_keys.add(row["key"])
            if Fraction(row["value"])>Fraction(16,5):low[row["value"]]=low.get(row["value"],0)+1
    return dict(ranks=result,low_histogram=low,low_above_threshold=sum(low.values()),rank8="analytically excluded; see ../catalogue/analytic/verify_rank8.py")

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--json",action="store_true");args=p.parse_args()
    report=summary(native.HERE)
    if args.json:
        print(json.dumps(report,sort_keys=True,indent=2))
    else:
        for r,x in report["ranks"].items():print(r,x["covered"],"/",x["total"],"open",x["missing"],"unpriced",dict(x["unpriced"]))
        print("Through rank five:",report["low_histogram"])
