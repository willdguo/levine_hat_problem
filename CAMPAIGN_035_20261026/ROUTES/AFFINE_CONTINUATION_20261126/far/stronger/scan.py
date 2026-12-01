"""Direct exact upper for every original or boundary-extension cell at the new premise."""
from collections import Counter,defaultdict
from fractions import Fraction as F
import fcntl
import json
from multiprocessing import get_context
from pathlib import Path
import tempfile
import sys
from datetime import datetime,timezone
import far_model as model


def log(message):
    line=f"{datetime.now(timezone.utc).isoformat(timespec='seconds')} {message}"
    print(line,flush=True)
    with (model.HERE/"progress.log").open("a") as stream:
        print(line,file=stream,flush=True)


def entry(cell):
    key,l,r,p,q=cell
    return dict(source=key,l=l,r=r,p=str(p),q=str(q),**model.inputs_id(),
                scan_sha256=model.digest(Path(__file__).read_bytes()))


def receipt(cell):
    _,l,r,p,q=cell
    key=model.rect_key(l,r,p,q)
    return model.HERE/"receipts"/(model.digest(key.encode())[:25]+".json")


def read(cell):
    item=json.loads(receipt(cell).read_text())
    assert all(item[k]==v for k,v in entry(cell).items())
    assert item["status"] in ("paid","sparse","native","pending")
    if item["status"]=="native":assert F(item["upper"])<=model.TARGET
    return item


def scan_group(cells):
    for cell in cells:
        key,l,r,p,q=cell
        a,b=model.cuts(l,p,q)
        ans=entry(cell)
        if a>=b:
            assert F(313,500)+(q-F(1,2))/4<=model.TARGET or (1-F(l,20000)+F(5,8)+(1-p)/2)/2<=model.TARGET
            ans["status"]="sparse" if q<=F(1,2)+4*(model.TARGET-model.SPARSE) else "paid"
        else:
            ans.update(a=str(a),b=str(b))
            # On changed geometries source row indexing may cease to match; only
            # a successfully evaluated nonnegative dual is a certificate.
            observations=[]
            for c,d in dict.fromkeys([(a,b),(p,q)]):
                try:
                    u=model.old_bound(key,model.matrix(key,l,r,c,d))
                    observations.append(dict(p=str(c),q=str(d),upper=str(u)))
                    if u<=model.TARGET:
                        ans.update(status="native",upper=str(u),verified_p=str(c),verified_q=str(d))
                        break
                except (AssertionError,IndexError) as exc:
                    if (l,r,c,d)==model.geometry.rectangle(key): raise
                    observations.append(dict(p=str(c),q=str(d),exception=type(exc).__name__,message=str(exc)))
            ans["attempts"]=observations
            ans.setdefault("status","pending")
        model.write_json(receipt(cell),ans)
    return len(cells)


def main():
    with tempfile.TemporaryDirectory(prefix="far-6284-source-") as source:
        model.get_inputs(source,sys.argv[1] if len(sys.argv)>1 else None)
        plan=model.plan()
        remaining=defaultdict(list)
        for cell in plan:
            if receipt(cell).exists():read(cell)
            else:remaining[(cell[1],cell[2],tuple(model.saved[cell[0]][0]))].append(cell)
        jobs=sorted(remaining.values(),key=lambda g:(-sum(model.cuts(c[1],c[3],c[4])[0]<model.cuts(c[1],c[3],c[4])[1] for c in g),-len(g)))
        count=len(plan)-sum(map(len,jobs))
        log(f"Verified source and coverage. Baseline has {len(plan)} cells, {count} completed.")
        if jobs:
            with get_context("fork").Pool(2) as pool:
                for n in pool.imap_unordered(scan_group,jobs):
                    count+=n
                    if n>=5 or count==len(plan):log(f"Scanned {count}/{len(plan)} cells.")
        records=[read(c) for c in plan]
        counts=Counter(row["status"] for row in records)
        pending=[row for row in records if row["status"]=="pending"]
        model.write_json(model.HERE/"baseline.json",dict(**model.inputs_id(),counts=counts,native_max=max(
            (F(row["upper"]) for row in records if row["status"]=="native"),default=F(0)).__str__(),
            pending=[dict(source=x["source"],l=x["l"],r=x["r"],p=x["p"],q=x["q"],a=x["a"],b=x["b"],attempts=x["attempts"]) for x in pending],
            receipt_sha256={receipt(c).name:model.digest(receipt(c).read_bytes()) for c in plan}))
        log(f"Final baseline {dict(counts)}; exact unresolved records in baseline.json.")


if __name__=="__main__":
    with (model.HERE/"progress.log").open("a") as stream:
        fcntl.flock(stream,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
