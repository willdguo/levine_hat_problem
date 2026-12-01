"""Emit a deterministic standalone proof supplement for the 121-class census."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib
import json

here=Path(__file__).resolve().parent
old=here.parent/"catalogue"
out=here/"raw-16-5.zip"
files={}
def add(target,src):
    assert target not in files and src.is_file(),target
    files[target]=src.read_bytes()
for f in ("COMPLETE_CENSUS.md","HIGH_FILTER.md","BOOK_SHAPES.md","TRIANGLE_SEPARATION.md","complete.json","high-price-replay.json",
          "native.py","quotients.py","recover_high.py","high_fast.py","high_tail.inc","k4_screen.inc","rank5_prune.py",
          "replay_prices.py","rank6_post.py","rank6_prices.inc","rank6_confirm.inc","verify_complete.py","classify.py","progress.py",
          "triangle_structure.py","check_collision.py","book_shapes.py"):
    add("catalogue_16_5/"+f,here/f)
for base in ("through-four","rank-five","rank-six-251"):
    d=here/"classes"/base
    add("catalogue_16_5/classes/"+base+"/verified.json",d/"verified.json")
    for f in sorted((d/("minimax" if base=="rank-six-251" else "new")).iterdir()):
        if f.suffix in (".gz",".json"):add("catalogue_16_5/"+str(f.relative_to(here)),f)
for f in sorted((here/'quotients').glob('*.data')):add("catalogue_16_5/quotients/"+f.name,f)
add("catalogue_16_5/quotients/quotient-receipts.json",here/"quotients/quotient-receipts.json")
for d in sorted((here/"shards").glob('r*-*')):
    if not d.is_dir():continue
    rank=int(d.name.split('-')[0][1:]);cert="rank6-receipt.json" if rank==6 else "receipt.json"
    if not (d/cert).is_file():continue
    rec=json.loads((d/cert).read_text())
    names=[cert,"physical.data"] if rank<=5 else [cert,*rec["files"]]
    if rank==6 and rec["surviving_physical_spaces"]:names.extend(["recovered.data","recovery.json"])
    for f in names:add("catalogue_16_5/shards/"+d.name+"/"+f,d/f)
for f in ("RESULTS.md","boundary_prices.json","verify_boundary.py","verify_structure.py","analytic/RANK_EIGHT.md","analytic/verify_rank8.py"):
    add("catalogue/"+f,old/f)
add("replay.py",here/"portable_replay.py")
add("README.md",here/"PORTABLE.md")
with ZipFile(out,'w',compression=ZIP_DEFLATED,compresslevel=9) as z:
    for name,raw in sorted(files.items()):
        item=ZipInfo(name,(1980,1,1,0,0,0));item.external_attr=0o100644<<16
        z.writestr(item,raw,compress_type=ZIP_DEFLATED,compresslevel=9)
with ZipFile(out) as z:
    assert z.testzip() is None and len(z.namelist())==len(files)
print(len(files),out.stat().st_size,hashlib.sha256(out.read_bytes()).hexdigest())
