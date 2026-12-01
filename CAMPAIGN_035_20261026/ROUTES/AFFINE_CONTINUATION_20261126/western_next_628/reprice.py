"""Re-evaluate the original 66 western multipliers under the lower .628 premise."""
import argparse
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
sys.dont_write_bytecode=True
sys.path.insert(0,str(ROUTE/"western_root"))
import cover


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--work",type=Path,required=True)
    args=ap.parse_args()
    cover.initialize(args.work)
    m=cover.model; t=F(157,250)
    m.T=m.previous.TARGET=cover.TARGET=t
    prev=ROUTE/"western_root"
    (HERE/"receipts").mkdir(exist_ok=True)
    records=[]
    for path in sorted((prev/"receipts").glob("*.json")):
        old=json.loads(path.read_bytes())
        assert F(old["target"])==F(201,320) and old["accepted"]
        box=cover.geometry(old);i=old["index"];typ=old["method"]
        dest=HERE/"receipts"/path.name
        if dest.exists():
            rec=json.loads(dest.read_bytes())
            assert rec["old_receipt_sha256"]==cover.sha256(path.read_bytes()).hexdigest()
        else:
            kind,system=list(cover.systems(i,box,typ))[-1]
            assert kind==typ
            raw=(prev/old["dual"]).read_bytes()
            assert cover.sha256(raw).hexdigest()==old["dual_sha"]
            original=json.loads(gzip.decompress(raw))
            cert=cover.fit(original,system)
            bound=cover.high_precision.price(system,cert,old["denominator"])
            rec=dict(index=i,l=box[0],r=box[1],p=str(box[2]),q=str(box[3]),
                     target=str(t),upper=str(bound),passes=bound<=t,mode=old["mode"],
                     method=kind,denominator=old["denominator"],source_dual=old["dual_sha"],
                     old_receipt_sha256=cover.sha256(path.read_bytes()).hexdigest(),
                     fitted_sha256=cover.sha256(m.admin.jsonbytes(cert)).hexdigest())
            m.admin.atomic(dest,m.admin.jsonbytes(rec))
        records.append(rec)
        if len(records)%10==0:
            print(len(records),sum(z["passes"] for z in records),flush=True)
    gaps=m.missing(*cover.DOMAIN,[cover.geometry(h) for h in records if h["passes"]])
    report=dict(numeric_premise=str(t),regional_only=True,roots=len(records),
                passes=sum(h["passes"] for h in records),
                gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps])
    m.admin.atomic(HERE/"summary.json",m.admin.jsonbytes(report))
    print(json.dumps(report),flush=True)


if __name__=="__main__":
    main()
