"""Check pinned keys, exact comparisons and closed coverage of the continued affine bound.

The numerical dual replays are in central, wings and far. This is a second,
standard-library-only assembly check of their inputs and results.
"""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import gzip
import json
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
PACKET = "research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1"
TARGET = F(62849999, 100000000)

def digest(data):
    return sha256(data).hexdigest()

def source_cells(name):
    path = f"{PIN}:{PACKET}/experiments/{name}.json.gz"
    data = subprocess.check_output(["git", "show", path], cwd=ROOT)
    return set(json.loads(gzip.decompress(data))), digest(data)

def parse(key):
    l, r, a, b, c, *den = map(int,key.split("/"))
    assert len(den) <= 1
    p, q = F(a,b), F(c,den[0] if den else 1)
    assert l < r and F(1,2) <= p < q <= 1
    assert f"{l}/{r}/{p}/{q}" == key
    return l, r, p, q

def cover(keys, start, stop, low=F(1,2), high=F(1)):
    cells = [parse(k) for k in keys]
    endpoints = sorted({start,stop} | {v for l,r,_,_ in cells for v in (l,r) if start<v<stop})
    for a,b in zip(endpoints,endpoints[1:]):
        intervals = sorted((p,q) for l,r,p,q in cells if l<=a and b<=r)
        cursor = low
        for p,q in intervals:
            assert p <= cursor, (a,b,cursor)
            cursor = max(cursor,q)
        assert cursor >= high, (a,b,cursor)

def read(path):
    return json.loads(path.read_text())

def main():
    if not __debug__:
        raise RuntimeError("Enable Python assertions.")
    limits = {}
    keys, sha = source_cells("r31_signed_middle_upper")
    keys = {k for k in keys if parse(k)[1]>8500 and parse(k)[0]<8650}
    assert len(keys)==854
    cover(keys,8500,8650)
    directory = ROOT/"central"
    summary = read(directory/"summary.json")
    paid = set()
    for key in keys:
        l, _, p, _ = parse(key)
        if (1-F(l,20000)+F(5,8)+(1-p)/2)/2 <= TARGET:
            paid.add(key)
    assert len(paid)==399 and paid==set(summary["paid_keys"])
    verified = set()
    maxima = []
    for name, expected in summary["receipts_sha256"].items():
        path = directory/"receipts"/name
        assert digest(path.read_bytes())==expected
        row = read(path)
        assert row["source_git_commit"]==PIN and row["certificate_sha256"]==sha
        assert row["runner_sha256"]==digest((directory/"verify.py").read_bytes())
        assert F(row["signed_premise"])==F(row["signed_limit"])==TARGET
        assert not verified.intersection(row["keys"])
        verified.update(row["keys"])
        maxima.append(F(row["largest_native_upper"]))
    assert len(maxima)==22 and verified==keys-paid and max(maxima)<=TARGET
    assert F(summary["largest_native_upper"])==max(maxima)
    limits["central"] = str(max(maxima))

    for tag,archive,start,stop,count in [
        ("upper","r31_signed_upper_wing",8650,8900,590),
        ("middle","r29_signed_middle_wing",8900,9120,182),
    ]:
        keys, sha = source_cells(archive)
        cover(keys,start,stop)
        folder = ROOT/"wings"
        summary = read(folder/f"{tag}-verified.json")
        data = (folder/f"{tag}-receipts.jsonl").read_bytes()
        assert digest(data)==summary["receipt_sha256"]
        rows=[json.loads(s) for s in data.splitlines()]
        assert len(rows)==len(keys)==count and {r["key"] for r in rows}==keys
        assert all(r["pin"]==PIN and F(r["target"])==TARGET and r["archive_sha256"]==sha for r in rows)
        largest=max(F(r["upper"]) for r in rows)
        assert largest==F(summary["max_upper"])<=TARGET
        limits[tag]=str(largest)

    keys, sha = source_cells("r28_signed_dense_wing")
    assert len(keys)==276 and sha=="41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386"
    cover(keys,9120,9440)
    density=[F(i,16) for i in range(8,14)]
    original={f"9420/9440/{p}/{q}" for p,q in zip(density,density[1:])}
    assert original<=keys
    cover({k.replace("/9440/","/9441/") for k in original},9420,9441,high=F(13,16))
    directory=ROOT/"far"
    assert digest((directory/"far_replay.py").read_bytes())=="470d21b53be0a4f743f4bd101ef54e804e4996431ab82b7c7a11364de3654f5d"
    log=(directory/"far_8.log").read_bytes()
    assert digest(log)=="61df262087bd0858b065d127ff86c41834c4aa45a5b053aef4cc940933b03370"
    lines=log.decode().splitlines()
    assert lines[0]==f"target {TARGET}"
    assert lines[-2].split()[:3]==["original","cover","276"]
    assert lines[-1].split()[:3]==["extended","cover","5"]
    for tag,line in (("far",lines[-2]),("extended",lines[-1])):
        value=F(line.split()[3]); assert value<=TARGET
        limits[tag]=str(value)
    assert F(20051,32000)==((2-F(13,16))*(1-F(9420,20000))+F(5,8))/2<TARGET
    assert F(100559,160000)==F(5,8)+(1-F(9441,10000))/16<TARGET
    probability=(5+TARGET)/16
    assert F(11257,32000)-probability==F(1,1600000000)
    print(json.dumps(dict(source_commit=PIN, signed_target=str(TARGET),
                          probability_upper=str(probability), local_maxima=limits),indent=2))

if __name__=="__main__":
    main()
