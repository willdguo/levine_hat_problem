"""Inspect all candidate duals on the exact new geometric cover, serially."""
import argparse
from collections import Counter
from datetime import datetime,timezone
from fractions import Fraction as F
import fcntl
import json
from pathlib import Path
import tempfile
import model

H=model.HERE
n=model.native


def log(m):
    t=datetime.now(timezone.utc).isoformat(timespec="seconds")
    print(t,m,flush=True)
    with (H/"progress.log").open("a") as f:print(t,m,file=f,flush=True)


def ident(cell):
    key,l,r,p,q=cell
    return dict(source=key,l=l,r=r,p=str(p),q=str(q),**model.identity(),
                scan=n.digest(Path(__file__).read_bytes()))


def load(cell):
    row=json.loads(model.receipt(cell).read_bytes())
    assert all(row[k]==v for k,v in ident(cell).items())
    return row


def one(cell):
    key,l,r,p,q=cell
    a,b=model.cuts(l,r,p,q)
    row=ident(cell)
    row.update(a=str(a),b=str(b))
    if a>=b:
        row["status"]="analytic"
    else:
        row["trials"]=[]
        for c,d in dict.fromkeys([(a,b),(p,q)]):
            mat=model.matrix(key,l,r,c,d)
            for name,cert in model.candidates(key).items():
                try:
                    u=n.base.certify(mat,cert)
                    row["trials"].append([name,str(c),str(d),str(u)])
                    if u<=model.TARGET:
                        row.update(status="native",dual=name,lo=str(c),hi=str(d),upper=str(u))
                        break
                except (IndexError,AssertionError) as e:
                    if name=="main" and (l,r,c,d)==n.geometry.rectangle(key):raise
                    row["trials"].append([name,str(c),str(d),type(e).__name__])
            if row.get("status")=="native":break
        row.setdefault("status","pending")
    n.write_json(model.receipt(cell),row)
    return row


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("profiles",nargs="?")
    args=ap.parse_args()
    with tempfile.TemporaryDirectory(prefix="levine-far-201-") as tmp:
        model.setup(tmp,args.profiles)
        cells=sorted(model.geometry(),key=lambda c:(c[1],c[2],n.saved[c[0]][0],c[3],c[4]))
        cnt=Counter(); allrows=[]
        log(f"Started serial exact baseline with {len(cells)} geometric cells.")
        for i,c in enumerate(cells,1):
            row=load(c) if model.receipt(c).exists() else one(c)
            allrows.append(row);cnt[row["status"]]+=1
            if i%50==0:log(f"Baseline {i}/{len(cells)} {dict(cnt)}")
        summary=dict(target=str(model.TARGET),**{k:v for k,v in model.identity().items() if k!="target"},
                     counts=cnt,receipt_digests={model.receipt(c).name:n.digest(model.receipt(c).read_bytes()) for c in cells},
                     pending=[r for r in allrows if r["status"]=="pending"])
        n.write_json(H/"baseline.json",summary)
        log(f"Baseline complete {dict(cnt)}")


if __name__=="__main__":
    with (H/"progress.log").open("a") as stream:
        fcntl.flock(stream,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
