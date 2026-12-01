"""Rebuild the November census at the first new triangle price, 155/48."""
import argparse
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import subprocess
import sys


PIN = "5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4"
EXPERIMENTS = ("research_checkpoints/levine_v2/physical_extensions_20261128/"
               "sources_by_packet/Levine_physical_extensions_v1/experiments")
L = F(155,48)
DIST = F(31,2) - 15*L/4
TOTAL = 15*L/8
assert (DIST,TOTAL,2*L)==(F(217,64),F(775,128),F(155,24))

# The source uses both ordinary and twice-scaled costs. Keep its inequality
# signs and floor placement. The wide products are evaluated before division.
CHANGES = {
    "catalogue_quotients": [
        ("271, cutoff_denominator = 80","217, cutoff_denominator = 64")],
    "catalogue_graphs": [
        ("1938 * count / 320","775LL * count / 128"),
        ("100 * aggregate <= 646 * mix.mass * count","24 * (__int128)aggregate <= 155 * (__int128)mix.mass * count"),
        ("160 * dist < 542 * (1 << m)","64LL * dist < 217LL * (1 << m)"),
        ("320 * sum <= 1938 * sz","128LL * sum <= 775LL * sz"),
        ("100 * x <= 646 * sz","24LL * x <= 155LL * sz"),
        ("160 * w < 542 * (1 << r)","64LL * w < 217LL * (1 << r)")],
    "catalogue_gradients": [
        ("id != 10445 || total_tested != 7216891","id != 10445"),
        ("(1938*size)/320","(775LL*size)/128"),
        ("200*total<=646*size","48LL*total<=155LL*size"),
        ("320*total <= 1938*size","128LL*total <= 775LL*size"),
        ("100*(total+extra)<=646*size","24LL*(total+extra)<=155LL*size"),
        ("100*sum <= 646*size","24LL*sum <= 155LL*size"),
        ("160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)",
         "64LL*((total_weight<<intersection_rank)+extra_cost)>=217LL*(1<<m)"),
        ("160 * lower < 542 * (1 << m)","64LL * lower < 217LL * (1 << m)")],
    "catalogue_covers":[("160 * sum > 969 * half","128ULL * sum > 775ULL * half")],
}


def source(name):
    return subprocess.check_output(["git","show",f"{PIN}:{EXPERIMENTS}/{name}"])


def contents(path):
    return path.read_text().splitlines()


def run(work, *, verify_output=False):
    work.mkdir(parents=True,exist_ok=True)
    for name,replacements in CHANGES.items():
        code=source(name+".cpp").decode()
        for before,after in replacements:
            expected=2 if (name,before)==("catalogue_graphs","100 * x <= 646 * sz") else 1
            assert code.count(before)==expected, (name,before)
            code=code.replace(before,after)
        (work/(name+".cpp")).write_text(code)
        if not verify_output:
            subprocess.run(["c++","-std=c++17","-O3",name+".cpp","-o",name],cwd=work,check=True)
    for name in ("catalogue_reference/raw_weights.txt","catalogue_reference/verify_shapes.py",
                 "catalogue_reference/oriented_shapes.json","catalogue_prices.json","verify_catalogue.py"):
        path=work/name
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(source(name))
    def compute(program,outfile,*arguments,input_file=None,allowed=(0,)):
        if verify_output:
            assert (work/outfile).is_file()
            return
        print("Computing",program,flush=True)
        with (work/outfile).open("wb") as out,(work/(program+".log")).open("wb") as log:
            res=subprocess.run([str(work/program),*arguments],cwd=work,input=input_file,
                               stdout=out,stderr=log)
        assert res.returncode in allowed,(program,res.returncode)
    compute("catalogue_quotients","quotients.data")
    qrows=[list(map(int,s.split())) for s in contents(work/"quotients.data")]
    counts=Counter(r[0] for r in qrows)
    assert counts==dict(enumerate((12,130,1522,5952,2541,269,18,1),1))
    assert all(len(row)==row[0]+2 and 64*row[1]<217*(1<<row[0]) for row in qrows)
    last=sum(counts[r] for r in range(1,6))-1
    compute("catalogue_graphs","low.data","quotients.data","catalogue_reference/raw_weights.txt",
            "0",str(last),"15",allowed=(0,1))
    low=contents(work/"low.data")
    summary=re.search(r"checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z",
                      (work/"catalogue_graphs.log").read_text())
    assert summary and int(summary[3])==len(low)
    compute("catalogue_gradients","high.data","quotients.data")
    high=contents(work/"high.data")
    tested,*desc=high[-1].split()
    assert desc==["post-minor","cut","spaces"] and int(tested)>0
    compute("catalogue_covers","physical.data",input_file=("\n".join(high[:-1])+"\n").encode())
    physical=contents(work/"physical.data")
    assert len(physical)==len(high)-1
    covers=0;active=0
    for src,line in zip(high,physical):
        tag,idx,count,*basis=src.split()
        orbit,rank,num,_,alive=map(int,line.split())
        assert tag=="C" and int(count)>0 and int(idx)==orbit and len(basis)==rank
        covers+=num;active+=alive
    report=dict(cutoff=str(L),pin=PIN,quotients=dict(counts),low_raw=len(low),
                low_orientations=int(summary[1]),low_graphs=int(summary[2]),
                high_tested=int(tested),high_residuals=len(physical),high_graphs=covers,
                high_surviving=active)
    print(json.dumps(report),flush=True)
    (work/"counts.json").write_text(json.dumps(report,indent=2)+"\n")
    assert active==0, "Residual high-rank orientations require further pricing."
    spec=importlib.util.spec_from_file_location("native_classes",work/"verify_catalogue.py")
    ver=importlib.util.module_from_spec(spec);spec.loader.exec_module(ver);ver.LEVEL=L
    extra=json.loads(Path(__file__).with_name("extra_prices.json").read_bytes())
    original=list(low)
    assert len(extra)==2 and len({row["record"] for row in extra})==2
    shapes=ver.load_shapes()
    for row in extra:
        assert original.count(row["record"])==1
        assert ver.exact_upper(row["record"],row["normals"],shapes)==F(row["value"])<=L
        original.remove(row["record"])
    ver.verify_classes(original)
    report["additional_low_prices"]=[row["value"] for row in extra]
    report["classes_above_cutoff"]=14
    report["hashes"]={p:sha256((work/p).read_bytes()).hexdigest() for p in
                      ("quotients.data","low.data","high.data","physical.data")}
    return report


if __name__=="__main__":
    assert __debug__
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work",type=Path)
    parser.add_argument("--receipt",type=Path)
    parser.add_argument("--verify-output",action="store_true",
                        help="Check an existing completed run's integer outputs; omit to regenerate all of them.")
    args=parser.parse_args()
    report=run(args.work.resolve(),verify_output=args.verify_output)
    if args.receipt:args.receipt.write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report),flush=True)
