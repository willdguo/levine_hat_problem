"""Vendor the frozen, proof-only 620-leaf central selection with a loaded-profile API."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import gzip
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
CANONICAL=ROUTE/"matched/third/intermediate_628391"
OUT=HERE/"central_bands"
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CORE="8d89a9ae1c3e63f7946e2154c4116232aabeff6857ab3a6dda5d4619bc25aaa0"
PACKET="f272cbd2821b157bc56439584d966b0bd9a19295fa110d8418826bf3a2a8364e"
A_SHA="72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491"
ROWS={
    'matched_rows': ('matched/matched_rows.py','2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1'),
    'kernel_count_rows': ('matched/kernel_count_rows.py','769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
    'lex_counts': ('dual_search/lex_counts.py','29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1'),
    'raw_rooted': ('matched/raw_rooted.py','8bacd24abb862a8ed5388ea3f4718178dbb3ccbf5ba491085b82b60887f62c35'),
    'unsigned_pay': ('matched/third/experimental/unsigned_pay.py','13c4986f07c6ac6caece2acac3d856263196ea9eb172683a56b4dbf320ebebab'),
    'oriented_rows': ('far/middle_third/oriented_rows.py','b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'),
    'kernel_pair_charge': ('wings/third/kernel_pair_charge.py','63cc57494488c92c40a79724d60e24d04141f09b19fc1ebd3fbbec40d5ad8a43'),
}


def pinned(path,digest):
    content=path.read_bytes()
    assert sha256(content).hexdigest()==digest,path
    return content


def replace_once(s,old,new):
    assert s.count(old)==1,old
    return s.replace(old,new)


def main():
    assert __debug__
    raw=pinned(CANONICAL/"central_628391.json.gz",PACKET)
    data=json.loads(gzip.decompress(raw))
    counts=Counter(x["method"] for x in data["leaves"])
    assert counts==dict(paid=387,archive=117,matched=2,**{'raw-grid':46},oriented=68)
    assert F(data["target"])==F(201,320) and F(data["ceiling"])==F(628391,10**6)
    assert {x["dual"] for x in data["leaves"] if "dual" in x}==set(range(116))
    assert {i for row in data["duals"] for i in row}==set(range(22966))
    numeric=pinned(CANONICAL/"verify.py",CORE).decode()
    numeric=replace_once(numeric,"ROUTE = HERE.parents[2]\n","")
    numeric=replace_once(numeric,"row_paths={k:ROUTE/path for k,(path,_) in ROWS.items()}",
                         "row_paths={k:HERE/'rows'/(k+'.py') for k in ROWS}")
    native=numeric.encode()
    entry=(HERE/"entrypoint.in").read_text()
    entry=replace_once(entry,"@@CORE@@",sha256(native).hexdigest()).encode()
    files={"central_628391.json.gz":raw,"replay_core.py":native,"verify.py":entry}
    for name,(path,digest) in ROWS.items():
        files["rows/"+name+".py"]=pinned(ROUTE/path,digest)
    manifest=dict(format=1,entry="verify.py",call="verify(experiments, profiles)",
                  source_commit=PIN,canonical_core_sha256=CORE,archive=data["archive"],
                  archive_sha256=A_SHA,pricing_premise=str(F(201,320)),target=str(F(628391,10**6)),
                  coefficient_band=["17/20","173/200"],density_band=["1/2","1"],
                  leaf_count=len(data["leaves"]),method_counts=dict(counts),files={
                      k:sha256(v).hexdigest() for k,v in files.items()})
    files["MANIFEST.json"]=(json.dumps(manifest,indent=2,sort_keys=True)+"\n").encode()
    for name,content in files.items():
        path=OUT/name
        path.parent.mkdir(exist_ok=True,parents=True)
        if path.is_file(): assert path.read_bytes()==content,path
        else: path.write_bytes(content)
    assert set(files)=={p.relative_to(OUT).as_posix() for p in OUT.rglob("*") if p.is_file() and "__pycache__" not in p.parts}
    print("bytes",sum(map(len,files.values())),"files",len(files),"manifest",sha256(files["MANIFEST.json"]).hexdigest())


if __name__=="__main__":main()
