"""Exact portable replay on 0.89 <= M <= 1, signed threshold 62849999/100000000."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile

DIRECTORY=Path(__file__).resolve().parent
TARGET=F(628391,1000000)
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT="research_checkpoints/levine_v2/affine_20261119"
SOURCE_MANIFEST="109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
MATCHED_SHA="2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1"
PACKET_SHA="a48da1025e5d80670f15eb060e63989af22f57cebc6e756dc6d2db754d571862"
ARCHIVES={
    "middle":("r29_signed_middle_wing.json.gz",8900,9120,9120,182,
              "d811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d"),
    "far":("r28_signed_dense_wing.json.gz",9120,9440,9458,276,
           "41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386"),
}


def pin(path,expected):
    data=Path(path).read_bytes()
    if sha256(data).hexdigest()!=expected:raise ValueError(f"SHA-256 mismatch: {path}")
    return data


def systems(experiments,profiles):
    if not __debug__:raise RuntimeError("Enable Python assertions for this proof.")
    experiments=Path(experiments).resolve();sys.path.insert(0,str(experiments))
    import numpy as np
    import r26_conditional_verify as base
    import r26_high_moments as geometry
    import r26_refined_dense as refined
    assert len(profiles)==5
    row_path=DIRECTORY/"matched_rows.py";pin(row_path,MATCHED_SHA)
    spec=importlib.util.spec_from_file_location("bridge_far_matched",row_path)
    matched=importlib.util.module_from_spec(spec);spec.loader.exec_module(matched)
    @lru_cache(maxsize=3)
    def context(l,r,mode,width):
        return refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)
    def paid_blocks(system,m,n):
        g,b,blocks,*rest=system
        prices=[base.lower_integer(min(k*z+(4-k)*(1-z)/2-F(5,2) for z in (m,n))) for k in range(5)]
        result=[]
        for block in blocks:
            row=np.zeros((1,block.shape[1]),dtype=np.int64)
            row[0,:5]=prices;row[0,15:20]=-base.COEFFICIENT
            result.append(np.vstack((block,row)))
        return (g,b,result,*rest)
    def thin_global(system):
        g,b,*rest=system
        row=np.zeros((1,g.shape[1]),dtype=np.int64)
        row[0,:5]=[base.lower_integer(-F(k,16)) for k in range(5)]
        row[0,20]=base.COEFFICIENT
        return (np.vstack((g,row)),np.r_[b,base.upper_integer(F(501,1000))],*rest)
    banks={}
    for band,(name,lo,old_hi,hi,count,archive_sha) in ARCHIVES.items():
        archive=json.loads(gzip.decompress(pin(experiments/name,archive_sha)))
        assert len(archive)==count
        geometry.check_cover([geometry.rectangle(k) for k in archive],TARGET,lo,old_hi)
        banks[band]=archive

    def make(l,r,p,q,mode,width,kind):
        m,n=F(l,10000),F(r,10000)
        parts=refined.rows_at(context(l,r,mode,width),profiles[2],m,n,p,q,TARGET)
        system=refined.matrix(parts,m,n,p,q,TARGET)
        if kind in ("paid-dual","thin-paid","matched"):system=paid_blocks(system,m,n)
        if kind in ("thin-paid","matched"):system=thin_global(system)
        if kind=="matched":system=matched.augment_native(system,mode,m,n,p,q,TARGET)
        return system
    return geometry,base,banks,make


def comparisons(experiments,profiles,packet):
    geometry,base,banks,make=systems(experiments,profiles)
    assert packet["pin"]==PIN and F(packet["target"])==TARGET
    assert set(packet["bands"])==set(ARCHIVES)
    used=set()
    for band,(_,lo,_,hi,_,_) in ARCHIVES.items():
        archive=banks[band]
        rows=packet["bands"][band]
        boxes=[(x["l"],x["r"],F(x["p"]),F(x["q"])) for x in rows]
        assert all(type(l) is int and type(r) is int and lo<=l<r<=hi and F(1,2)<=p<q<=1 for l,r,p,q in boxes)
        geometry.check_cover(boxes,TARGET,lo,hi,allow_overlaps=True)
        for row in sorted(rows,key=lambda a:(a["l"],a["r"],a.get("root",""),F(a["p"]))):
            l,r,p,q=row["l"],row["r"],F(row["p"]),F(row["q"]);m,n=F(l,10000),F(r,10000)
            kind=row["kind"]
            if kind=="paid":u=max(F(5,8),F(17,16)-(m+p)/4)
            elif kind=="thin":u=max(F(5,8),F(313,500)+(q-F(1,2))/4)
            else:
                assert kind in ("archive","custom","paid-dual","thin-paid","matched")
                (mode,width),node=archive[row["root"]]
                assert node[0]=="dual" and mode in (25,36)
                system=make(l,r,p,q,mode,width,kind)
                if kind=="archive":cert=node[1]
                else:
                    cert=packet["duals"][row["dual"]];used.add(row["dual"])
                u=base.certify(system,cert)
            yield band,row,u
    assert used==set(packet["duals"])
    assert F(9458,10000)>=F(118,125) and F(5,8)+(1-F(9458,10000))/16<=TARGET


def verify(experiments,profiles):
    packet=json.loads(gzip.decompress(pin(DIRECTORY/"certificates.json.gz",PACKET_SHA)))
    counts={b:Counter() for b in ARCHIVES};worst={b:F(0) for b in ARCHIVES}
    numeric={b:F(0) for b in ARCHIVES}
    for band,row,u in comparisons(experiments,profiles,packet):
        assert u==F(row["upper"]) and u<=TARGET,(band,row,u)
        counts[band][row["kind"]]+=1;worst[band]=max(worst[band],u)
        if row["kind"] not in ("paid","thin"):numeric[band]=max(numeric[band],u)
    return dict(pin=PIN,target=str(TARGET),domain=["89/100","1"],analytic_start="9458/10000",
                bands={b:dict(rows=sum(counts[b].values()),kinds=counts[b],
                              largest_numeric=str(numeric[b]),largest_local=str(worst[b])) for b in ARCHIVES})


def main():
    if not __debug__:raise RuntimeError("Enable Python assertions for this proof.")
    ap=argparse.ArgumentParser();ap.add_argument("--repo",type=Path,default=Path.cwd());args=ap.parse_args()
    for key in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):os.environ[key]="1"
    sys.dont_write_bytecode=True
    with tempfile.TemporaryDirectory(prefix="levine-bridge-far-") as temp:
        with tempfile.TemporaryFile() as stream:
            subprocess.run(["git","-C",str(args.repo),"archive",PIN,CHECKPOINT],stdout=stream,check=True)
            stream.seek(0)
            with tarfile.open(fileobj=stream) as f:f.extractall(temp,filter="data")
        root=Path(temp)/CHECKPOINT
        manifest=json.loads(pin(root/"SHA256SUMS.json",SOURCE_MANIFEST));assert len(manifest)==357
        for name,expected in manifest.items():pin(root/name,expected)
        ex=root/"sources_by_packet/Levine_affine_upper_bound_v1/experiments";sys.path.insert(0,str(ex))
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        profiles=(*base.global_lp.setup(),base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
        print(json.dumps(verify(ex,profiles),sort_keys=True),flush=True)


if __name__=="__main__":main()
