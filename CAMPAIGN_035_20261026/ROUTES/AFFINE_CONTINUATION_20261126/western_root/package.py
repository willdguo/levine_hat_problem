"""Freeze a full subrectangle into the fifth milestone's western aggregate."""
import argparse
import gzip
from hashlib import sha256
import json
from fractions import Fraction as F
from pathlib import Path


HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
OUT=ROUTE/"MILESTONE_05_BUILD/low_bands/western_root"
HELPERS=ROUTE/"MILESTONE_05_BUILD/high_bands/rows"
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"


def digest(data):
    return sha256(data).hexdigest()


def encode(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"))+"\n").encode()


def main(middle):
    work=ROUTE/"western_root_second" if middle else HERE
    destination=ROUTE/"MILESTONE_05_BUILD/low_bands/western_root_second" if middle else OUT
    template=(HERE/"packed_verify.py").read_text()
    if middle:
        template=template.replace("F(5,8), F(27,32)","F(9,16), F(5,8)")
        template=template.replace("8650<=l<r<=8700","8662<=l<r<=8675")
        template=template.replace("{8650,8700}","{8662,8675}")
        template=template.replace('["173/200","87/100","5/8","27/32"]',
                                  '["4331/5000","347/400","9/16","5/8"]')
        start=template.index("        a,b,s,t=native.cover.rectangle(key)")
        stop=template.index('        typ=h["method"]',start)
        original_validation=template[start:stop]
        template=template[:start]+'''        if h.get("direct_box"):
            assert mode==40 and width==F(1,250) and F(3,4)<=m<=n<=F(4393,5000)
            assert F(1,2)<=p<=q<=1
        else:
'''+''.join("    "+line for line in original_validation.splitlines(keepends=True))+template[stop:]
    receipts=sorted((work/"receipts").glob("*.json"))
    if middle:
        receipts+=sorted((work/"direct40/receipts").glob("*.json"))
    entries=[json.loads(f.read_bytes()) for f in receipts]
    region=(8662,8675,F(9,16),F(5,8)) if middle else (8650,8700,F(5,8),F(27,32))
    boxes=[(h["l"],h["r"],F(h["p"]),F(h["q"])) for h in entries]
    l0,r0,p0,q0=region
    assert all(l0<=l<r<=r0 and p0<=p<q<=q0 for l,r,p,q in boxes)
    knots=sorted({l0,r0}|{x for l,r,p,q in boxes for x in (l,r)})
    for a,b in zip(knots,knots[1:]):
        cursor=p0
        for p,q in sorted((p,q) for l,r,p,q in boxes if l<=a<b<=r):
            assert p<=cursor, (a,b,cursor,p)
            cursor=max(q,cursor)
        assert cursor==q0, (a,b,cursor,q0)
    order=sorted(range(len(entries)),key=lambda i: (entries[i]["l"],entries[i]["r"],
                  entries[i]["mode"],F(entries[i]["p"]),entries[i].get("index",-1)))
    (destination/"rows").mkdir(parents=True,exist_ok=True)
    helpers={}
    for f in sorted(HELPERS.glob("*.py")):
        data=f.read_bytes();helpers[f.stem]=digest(data)
        (destination/"rows"/f.name).write_bytes(data)
    parts=[]; part_id={};leaves=[]
    for i in order:
        h=entries[i]
        assert h["accepted"] and F(h["upper"])<=F(h["target"])==F(201,320)
        raw=(receipts[i].parent.parent/h["dual"]).read_bytes()
        assert digest(raw)==h["dual_sha"]
        indices=[]
        for part in json.loads(gzip.decompress(raw)):
            key=tuple((j,w) for j,w in part)
            if key not in part_id:
                part_id[key]=len(parts);parts.append(part)
            indices.append(part_id[key])
        record={k:h[k] for k in ("l","r","p","q","mode","width","method","denominator","upper")}
        record.update(key=h.get("key",""),index=h.get("index",-1))
        if h.get("direct_box"):
            record["direct_box"]=True
        record.update(parts=indices,receipt_sha256=digest(receipts[i].read_bytes()))
        leaves.append(record)
    payload=dict(pin=PIN,target="201/320",leaves=leaves,helpers=helpers,parts=parts)
    zipped=gzip.compress(encode(payload),mtime=0)
    (destination/"certificates.json.gz").write_bytes(zipped)
    checker_source=template
    assert checker_source.count("DIGEST_REPLACED_AT_PACKAGING")==1
    (destination/"verify.py").write_text(checker_source.replace("DIGEST_REPLACED_AT_PACKAGING",digest(zipped)))
    files={str(f.relative_to(destination)):digest(f.read_bytes()) for f in sorted(destination.rglob("*"))
           if f.is_file() and f.suffix in (".py",".gz") and "__pycache__" not in f.parts}
    domain=["4331/5000","347/400","9/16","5/8"] if middle else ["173/200","87/100","5/8","27/32"]
    manifest=dict(pin=PIN,target="201/320",closed_domain=domain,
                  leaf_count=len(leaves),max_upper=str(max(F(h["upper"]) for h in leaves)),
                  files=files)
    (destination/"MANIFEST.json").write_bytes(encode(manifest))
    print(len(leaves),digest((destination/"MANIFEST.json").read_bytes()),digest(zipped))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--middle",action="store_true")
    main(parser.parse_args().middle)
