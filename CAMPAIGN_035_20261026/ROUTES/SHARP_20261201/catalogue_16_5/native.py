"""Build the sharp raw catalogue engines from the pinned exhaustive census."""
from pathlib import Path
import argparse
import os
import subprocess

HERE=Path(__file__).resolve().parent
PIN="5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4"
BASE="research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments"
WORK=Path("/private/tmp/levine-sharp-catalogue-16-5")

def source(name):
    return subprocess.check_output(["git","show",f"{PIN}:{BASE}/{name}"],cwd=os.environ.get("LEVINE_PINNED_REPO",HERE))

QUERY='''        if (children.size() != static_cast<size_t>(expected[rank])) {
            return 1;
        }'''
GEND='''    if (orbit_counts != std::array<int, 9>{0, 12, 130, 1522, 5952, 2541, 269, 18, 1}) {
        return 2;
    }'''

EDITS={
 "catalogue_quotients":[
    ("271, cutoff_denominator = 80","7, cutoff_denominator = 2"),
    ("rank <= 9", "rank <= 8"),
    (QUERY,"        std::fflush(stdout);"),
    ('        std::fprintf(stderr, "Rank %d: %zu orbits, %zu spaces', '        std::fflush(stdout);\n        std::fprintf(stderr, "Rank %d: %zu orbits, %zu spaces')],
 "catalogue_graphs":[
    ("argc < 3 || argc > 6","argc != 6"),
    ("(only != 0 && only != 14 && only != 15)","only != 15"),
    ("        if (only != 15 && 2 * w", "        if (r > 5) return 2;\n        if (only != 15 && 2 * w"),
    ("1938 * count / 320","6 * count"),
    ("100 * aggregate <= 646 * mix.mass * count","5 * (__int128)aggregate <= 32 * (__int128)mix.mass * count"),
    ("160 * dist < 542 * (1 << m)","2 * dist < 7 * (1 << m)"),
    ("320 * sum <= 1938 * sz","sum <= 6 * sz"),
    ("100 * x <= 646 * sz","5 * x <= 32 * sz"),
    ("160 * w < 542 * (1 << r)","2 * w < 7 * (1 << r)"),
    ("last >= 10445 || ",""),
    (" : 10444;", " : 2000000000;"),
    (GEND,"    if (last >= id) return 2;")],
 "catalogue_gradients":[
    ("(1938*size)/320","6*size"),
    ("200*total<=646*size","5*total<=16*size"),
    ("320*total <= 1938*size","total <= 6*size"),
    ("100*(total+extra)<=646*size","5*(total+extra)<=32*size"),
    ("100*sum <= 646*size","5*sum <= 32*size"),
    ("160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)","2*((total_weight<<intersection_rank)+extra_cost)>=7*(1<<m)"),
    ("160 * lower < 542 * (1 << m)","2 * lower < 7 * (1 << m)"),
    ("if (argc == 2 && (id != 10445 || total_tested != 7216891)) return 1;","if (argc == 4 && (lo < 0 || lo > hi || hi >= id)) return 2;")],
 "catalogue_covers":[("160 * sum > 969 * half","sum > 6 * half")]
}

def build(work,name,*,prune=False):
    work.mkdir(parents=True,exist_ok=True)
    text=source(name+".cpp").decode()
    for old,new in EDITS[name]:
        assert old in text,old
        text=text.replace(old,new)
    if prune:
        assert name=="catalogue_graphs"
        from rank5_prune import enhance
        text=enhance(text)
    filename=work/(name+".cpp")
    filename.write_text(text)
    subprocess.run(["c++","-O3","-std=c++17",str(filename),"-o",str(work/name)],check=True)
    if name=="catalogue_graphs":
        (work/"raw_weights.txt").write_bytes(source("catalogue_reference/raw_weights.txt"))

if __name__=="__main__":
    a=argparse.ArgumentParser()
    a.add_argument("name",choices=EDITS)
    a.add_argument("--work",type=Path,default=WORK)
    args=a.parse_args()
    build(args.work,args.name)
