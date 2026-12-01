"""Collect only accepted exact witnesses for the two far coefficient bands."""
import argparse
from fractions import Fraction as F
import gzip
from hashlib import sha256
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED


HERE = Path(__file__).resolve().parent
ROUTE = HERE.parents[1]
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
TARGET = F(1571,2500)
MID_RESULT = "b7d583b1691b9d49fe2bde1a75c104b52a0b89d9ac69751dd11c5eb4e896bf5d"
FAR_RESULT = "5c9fb8672cee3457c193798da7a55abdc94e32f4905af53c1f33718336fdb2db"


def checked(path, digest):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == digest, path
    return data


def encode(value):
    return (json.dumps(value, separators=(",",":"), sort_keys=True)+"\n").encode()


def build(output):
    duals = {}
    def attach(row,path,digest):
        obj = json.loads(gzip.decompress(checked(path,digest)))
        key = sha256(encode(obj)).hexdigest()
        duals[key] = obj
        row["dual"] = key

    middle = ROUTE/"far/middle_stronger"
    mid = json.loads(checked(middle/"verified-complete.json",MID_RESULT))
    assert mid["pin"] == PIN and F(mid["target"]) == TARGET
    matched = checked(ROUTE/"matched/matched_rows.py",mid["dependencies"]["matched/matched_rows.py"])
    first = []
    for src in mid["leaves"]:
        row = {key:src[key] for key in ("l","r","p","q","upper")}
        kind = src["kind"]
        if kind in ("thin","paid"):
            row["kind"] = kind
        else:
            row["root"] = src["key"]
            if kind == "native":
                row["kind"] = "archive"
            elif kind == "fresh":
                row["kind"] = "paid-dual"
                attach(row,middle/src["dual"],src["sha256"])
            else:
                assert kind == "refined"
                model=src.get("model","thin-paid")
                assert model in ("thin-paid","matched-optimized")
                row["kind"] = "matched" if model == "matched-optimized" else "thin-paid"
                attach(row,middle/"fine"/src["dual"],src["sha256"])
        first.append(row)
    assert len(first) == 244

    far = ROUTE/"far/stronger"
    result = json.loads(checked(far/"verified.json",FAR_RESULT))
    assert result["pin"] == PIN and F(result["target"]) == TARGET and result["complete"]
    baseline = json.loads(checked(far/"baseline.json",result["baseline_sha256"]))
    second = []
    def analytic(l,r,p,q,kind):
        if p==q:
            return
        assert p<q
        bound = F(17,16)-(F(l,10000)+p)/4 if kind=="paid" else F(313,500)+(q-F(1,2))/4
        upper = max(F(5,8),bound)
        assert upper<=TARGET
        second.append(dict(l=l,r=r,p=str(p),q=str(q),kind=kind,upper=str(upper)))

    for name,digest in sorted(baseline["receipt_sha256"].items()):
        src = json.loads(checked(far/"receipts"/name,digest))
        l,r,p,q=src["l"],src["r"],F(src["p"]),F(src["q"])
        if src["status"] in ("paid","sparse"):
            analytic(l,r,p,q,"paid" if src["status"]=="paid" else "thin")
            continue
        a,b = F(src["a"]),F(src["b"])
        analytic(l,r,p,a,"thin")
        analytic(l,r,b,q,"paid")
        if src["status"]=="native":
            second.append(dict(l=l,r=r,p=src["verified_p"],q=src["verified_q"],
                               root=src["source"],kind="archive",upper=src["upper"]))
        else:
            assert src["status"]=="pending"
    for name,digest in sorted(result["repairs_sha256"].items()):
        if not name.endswith(".json"):
            continue
        src = json.loads(checked(far/"repairs"/name,digest))
        if src["state"]=="split":
            continue
        assert src["state"]=="pass" and src["method"]=="discovered"
        row={k:src[k] for k in ("l","r","p","q","upper")}
        row.update(root=src["source"],kind="custom")
        attach(row,far/"repairs"/src["dual"],src["dual_sha256"])
        second.append(row)
    assert sum(r["kind"]=="custom" for r in second)==16
    payload=dict(pin=PIN,target=str(TARGET),duals=duals,bands=dict(middle=first,far=second))
    files={
        "far_bands/verify.py":(HERE/"far_bands"/"verify.py").read_bytes(),
        "far_bands/matched_rows.py":matched,
        "far_bands/certificates.json":encode(payload),
    }
    with ZipFile(output,"w") as archive:
        for name,data in sorted(files.items()):
            item=ZipInfo(name,(1980,1,1,0,0,0))
            item.create_system=3
            item.external_attr=0o100644<<16
            archive.writestr(item,data,compress_type=ZIP_DEFLATED,compresslevel=9)
    print(f"{output}: {len(duals)} distinct saved duals, {output.stat().st_size} bytes, "
          f"SHA-256 {sha256(output.read_bytes()).hexdigest()}",flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",type=Path,default=HERE/"far_bands.zip")
    build(parser.parse_args().output)
