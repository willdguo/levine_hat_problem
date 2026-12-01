"""Materialize the changed-premise certificate as a standalone release component."""
from collections import Counter
from fractions import Fraction as F
import gzip
import json
from pathlib import Path

from verify import BUNDLE, DONOR, HERE, MANIFEST, METHODS, PIN, TARGET, atomic, digest, dump, pinned


def build():
    summary_path=HERE/"summary.json"
    summary=json.loads(summary_path.read_bytes())
    assert summary["complete"] is True and summary["passes"]==summary["total_leaves"]==921
    assert summary["target"]==str(TARGET) and summary["old_target"]==str(DONOR) and summary["pin"]==PIN
    manifest=json.loads(pinned(BUNDLE/"MANIFEST.json",MANIFEST))
    for name,h in manifest["files"].items():pinned(BUNDLE/name,h)
    packet_name="central_bridge.json.gz"
    pack=json.loads(gzip.decompress((BUNDLE/"central_6284.json.gz").read_bytes()))
    assert F(pack["target"])==DONOR and len(pack["leaves"])==921
    assert Counter(row["method"] for row in pack["leaves"])==METHODS
    receipt_bytes=[]
    for i,leaf in enumerate(pack["leaves"]):
        data=(HERE/"receipts"/f"{i:03d}.json").read_bytes()
        row=json.loads(data)
        assert row["index"]==i and row["inputs"]==summary["identity"]
        assert (row["box"],row["method"],row["key"],row["donor_upper"])==(leaf["box"],leaf["method"],leaf["key"],leaf["upper"])
        assert row["passes"] is True and F(row["upper"])<=TARGET
        receipt_bytes.append(data)
        leaf["upper"]=row["upper"]
    assert digest(b"".join(receipt_bytes))==summary["receipt_collection_sha"]
    assert max(F(leaf["upper"]) for leaf in pack["leaves"])==F(summary["maximum"])
    pack["target"]=str(TARGET)
    compressed=gzip.compress(dump(pack),compresslevel=9,mtime=0)

    def replace(text,old,new,count=1):
        assert text.count(old)==count,old
        return text.replace(old,new)

    core=(BUNDLE/"replay_core.py").read_text()
    core=replace(core,"TARGET = F(1571, 2500)","TARGET = F(62839999, 100000000)")
    core=replace(core,"central_6284.json.gz",packet_name)
    core=replace(core,manifest["files"]["central_6284.json.gz"],digest(compressed))
    # The deployed component passes explicit paths for all its own row modules.
    # Avoid indexing grandparents at import time on shallow extraction paths.
    core=replace(core,"ROUTE = HERE.parents[2]\n","")
    core=replace(core,"row_paths={name:ROUTE/rel for name,(rel,_) in ROWS.items()}","row_paths={name:HERE/'rows'/(name+'.py') for name in ROWS}")
    core_bytes=core.encode()
    entry=(BUNDLE/"verify.py").read_text()
    entry=replace(entry,manifest["files"]["replay_core.py"],digest(core_bytes))
    entry=replace(entry,"Fraction(1571, 2500)","Fraction(62839999, 100000000)")
    entry=replace(entry,"central_6284.json.gz",packet_name)
    outputs={packet_name:compressed,"replay_core.py":core_bytes,"verify.py":entry.encode()}
    for name in sorted(manifest["files"]):
        if name.startswith("rows/"):outputs[name]=(BUNDLE/name).read_bytes()
    assert len(outputs)==7
    portable=HERE/"central_bands"
    portable.mkdir(exist_ok=True)
    (portable/"rows").mkdir(exist_ok=True)
    pub=dict(manifest,target=str(TARGET),files={k:digest(v) for k,v in outputs.items()},
             donor_manifest=MANIFEST,new_receipt_summary=digest(summary_path.read_bytes()))
    outputs["MANIFEST.json"]=(json.dumps(pub,sort_keys=True,indent=2)+"\n").encode()
    for name,data in outputs.items():
        dest=portable/name
        if dest.exists():
            assert dest.read_bytes()==data,dest
        else:atomic(dest,data)
    assert set(outputs)=={p.relative_to(portable).as_posix() for p in portable.rglob("*")
                          if p.is_file() and "__pycache__" not in p.parts}
    print("Portable central proof:",sum(map(len,outputs.values())),"bytes,",len(outputs),"files;",
          "manifest",digest(outputs["MANIFEST.json"]),"packet",digest(compressed),flush=True)


if __name__=="__main__":
    if not __debug__:raise RuntimeError("Run with assertions enabled")
    build()
