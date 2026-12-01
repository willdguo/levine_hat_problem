"""Regenerate the low catalogue at 361/112 and check the 59 triangle certificates."""
import argparse
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import importlib.util
from itertools import product
import json
from pathlib import Path
import re
import subprocess

PIN="5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4"
BASE="research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments"
EARLY="research_checkpoints/levine_v2/exterior_refinements_20261128/sources_by_packet/Levine_exterior_bound_v1/experiments"
QHASH="fda941edcd3bb4f389fc1c60545363ad6dc11892cf66b7a776f4bc63b7461f4f"
L=Fraction(361,112)
M=Fraction(13,4)
T=Fraction(155,48)
assert (2*L,15*L/8,Fraction(31,2)-15*L/4)==(Fraction(361,56),Fraction(5415,896),Fraction(1529,448))

def blob(name,base=BASE):
    return subprocess.check_output(["git","show",f"{PIN}:{base}/{name}"])

def h(data):
    return sha256(data).hexdigest()

def native(work,quotients=None):
    work.mkdir(parents=True,exist_ok=True)
    if quotients is None:
        # The high-rank proof uses this same complete quotient list.
        qsrc=blob("catalogue_quotients.cpp").decode()
        old="271, cutoff_denominator = 80"
        assert qsrc.count(old)==1
        qsrc=qsrc.replace(old,"1529, cutoff_denominator = 448")
        assert qsrc.count("2541, 269, 18, 1, 0")==1
        qsrc=qsrc.replace("2541, 269, 18, 1, 0","2541, 320, 23, 1, 0")
        cpp=work/"low-quotients.cpp";cpp.write_text(qsrc)
        exe=work/"low-quotients"
        subprocess.run(["c++","-std=c++17","-O3",str(cpp),"-o",str(exe)],check=True)
        quotients=work/"low-quotients.data"
        with quotients.open("wb") as out,(work/"low-quotients.log").open("wb") as err:
            subprocess.run([str(exe)],stdout=out,stderr=err,check=True)
    qbytes=quotients.read_bytes()
    assert h(qbytes)==QHASH
    ranks=[int(row.split()[0]) for row in qbytes.splitlines()]
    assert ranks==sorted(ranks) and Counter(ranks)==dict(enumerate((12,130,1522,5952,2541,320,23,1),1))
    last=sum(r<=5 for r in ranks)-1
    src=blob("catalogue_graphs.cpp").decode()
    edits=[
        ("5952, 2541, 269, 18, 1}","5952, 2541, 320, 23, 1}",1),
        ("1938 * count / 320","5415LL * count / 896",1),
        ("100 * aggregate <= 646 * mix.mass * count","56 * (__int128)aggregate <= 361 * (__int128)mix.mass * count",1),
        ("160 * dist < 542 * (1 << m)","448LL * dist < 1529LL * (1 << m)",1),
        ("320 * sum <= 1938 * sz","896LL * sum <= 5415LL * sz",1),
        ("100 * x <= 646 * sz","56LL * x <= 361LL * sz",2),
        ("160 * w < 542 * (1 << r)","448LL * w < 1529LL * (1 << r)",1)]
    for a,b,count in edits:
        assert src.count(a)==count
        src=src.replace(a,b)
    cpp=work/"low-graphs.cpp";cpp.write_text(src)
    exe=work/"low-graphs"
    subprocess.run(["c++","-O3","-std=c++17",str(cpp),"-o",str(exe)],check=True)
    bank=work/"raw_weights.txt"
    bank.write_bytes(blob("catalogue_reference/raw_weights.txt"))
    outputs=work/"low.data";log=work/"low.log"
    with outputs.open("wb") as out,log.open("wb") as err:
        proc=subprocess.run([str(exe),str(quotients),str(bank),"0",str(last),"15"],stdout=out,stderr=err)
    lines=outputs.read_bytes().splitlines()
    summary=re.search(rb"checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z",log.read_bytes())
    assert summary and int(summary[3])==len(lines) and proc.returncode==int(bool(lines))
    return dict(source_sha=h(src.encode()),low_sha=h(outputs.read_bytes()),raw=len(lines),tested=int(summary[1]),graph_candidates=int(summary[2]),quotient_sha=QHASH)

def shapes_module(work):
    src=work/"pinned-shapes.py"
    src.write_bytes(blob("catalogue_reference/verify_shapes.py"))
    spec=importlib.util.spec_from_file_location("pinned_shapes_at_361",src)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    return m

def weights(s,normals):
    assert len(normals)==15 and all(type(i)==int and i>=0 for i in normals) and sum(normals)>0
    return [sum(p for p,H in zip(normals,s.EXTERIORS) if j in H) for j in range(15)]

def exact_upper(s,record,normals):
    stars,edges=s.decode(record)
    w=weights(s,normals)
    total=0
    for x in product((-1,1),repeat=len(stars)):
        b=[w[j]*(x[i]-x[k])//2 for j,(i,k) in enumerate(edges)]
        total+=max(sum(z*q for z,q in zip(b,c)) for c in s.WALSH)
    return Fraction(total,sum(normals)*(1<<len(stars)))

NORMALS=set(range(1,16))-{7,8,15}
HIGH=set(range(1,16))-{3,5,6}
Z={0,3,5,6}
def triangle(s,record,ceiling,certs=()):
    stars,edges=s.decode(record)
    fibers={}
    for pos,e in enumerate(edges,1):
        fibers.setdefault(tuple(sorted(e)),set()).add(pos)
    groups=[(e,P) for e,P in fibers.items() if len(P)==4]
    assert len(groups)==3 and set.union(*(P for e,P in groups))==HIGH
    assert all({v^min(P) for v in P}==Z for e,P in groups)
    head=sorted({i for edge,P in groups for i in edge})
    assert len(head)==3
    norms=[int(i in NORMALS) for i in range(1,16)]
    configurations=[(None,0,norms),*certs]
    entries=[(a,d,weights(s,p),sum(p)) for a,d,p in configurations]
    totals=[0]*len(entries);ideal=[0]*15
    for x in product((-1,1),repeat=len(stars)):
        directed=[(x[i]-x[j])//2 for i,j in edges]
        a,b,c=(x[i] for i in head)
        r=0 if a>c else 7 if b>a else 8 if c>b else None
        for i,(anchor,scale,w,mass) in enumerate(entries):
            scores=[sum(ww*z*cc for ww,z,cc in zip(w,directed,ch)) for ch in s.WALSH]
            if r is not None and i==0:
                assert scores[r]>=16+max(scores[:r]+scores[r+1:])
                assert all(directed[j-1]*s.WALSH[r][j-1]>=0 for j in HIGH)
                for j in HIGH:ideal[j-1]+=directed[j-1]*s.WALSH[r][j-1]
            elif r is not None:
                assert anchor in NORMALS and scale>0 and scale%4==0 and 32*mass<=13*scale
                for rr in range(16):
                    if rr==(r^anchor):scores[rr]+=scale
                    elif rr!=r:scores[rr]+=scale//4
            totals[i]+=max(scores)
    n=1<<len(stars)
    assert all(ideal[j-1]==n//2 for j in HIGH)
    assert Fraction(totals[0],12*n)==ceiling
    assert all(4*t<=13*n*mass for t,(a,d,w,mass) in zip(totals[1:],entries[1:]))
    for a in NORMALS:
        old=[e for j,e in enumerate(edges,1) if ((j&a).bit_count()%2)==0]
        m=Counter(tuple(sorted(e)) for e in old)
        assert sorted(m.values())==[1,2,2,2] and len({i for edge,num in m.items() if num==2 for i in edge})==3

def classify(work,extra_path):
    s=shapes_module(work)
    # The identified-leaf book lies exactly on the price boundary.  Check its
    # integer certificate separately even when the native signed bank drops it.
    boundary="0 786 128 26214 6585 8385 10 20 16640 2560 5120"
    boundary_normals=[1,0,0,0,0,1,1,1,1,0,0,0,0,1,1]
    assert exact_upper(s,boundary,boundary_normals)==L
    old=json.loads(blob("catalogue_reference/oriented_shapes.json"))["representatives"]
    prices=json.loads(blob("catalogue_prices.json"))
    projected=json.loads(blob("projected_prices.json",EARLY))
    assert len(projected)==132 and {(j,a) for j,a,_d,*_p in projected}=={(j,a) for j in range(11) for a in NORMALS}
    allowed={}
    for j,r in enumerate(old):
        s.check_value(r)
        k=s.canonical(r["record"])
        assert k not in allowed and Fraction(*r["value"])>L
        allowed[k]="old"
        if j<11:triangle(s,r["record"],M,[(a,d,p) for i,a,d,*p in projected if i==j])
    rejected={}
    for r in prices:
        key=s.canonical(r["record"])
        assert key not in allowed and key not in rejected
        u=exact_upper(s,r["record"],r["normal_weights"])
        assert u==Fraction(*r["upper"])
        if u>L:
            assert u==T
            triangle(s,r["record"],T)
            allowed[key]="secondary triangle"
        else:
            rejected[key]=u
    extras=json.loads(extra_path.read_text())
    supplemental=set()
    for rec in extras:
        key=s.canonical(rec["record"])
        assert key not in allowed and key not in rejected
        u=exact_upper(s,rec["record"],rec["normal_weights"])
        assert u==Fraction(rec["upper"]) and u<=L
        rejected[key]=u
        supplemental.add(key)
    raw=(work/"low.data").read_text().splitlines()
    groups=Counter(s.canonical(record) for record in raw)
    unknown=set(groups)-set(allowed)-set(rejected)
    assert not unknown, f"additional residual classes: {len(unknown)}"
    assert supplemental<=set(groups)
    assert set(allowed)<=set(groups) and Counter(allowed.values())=={"old":14,"secondary triangle":48}
    assert s.canonical(boundary) not in allowed
    assert T-L==Fraction(1,168)
    assert Fraction(3,4)*(T-L)==Fraction(1,224)<Fraction(13,32)*(M-T)==Fraction(13,1536)
    e=Fraction(3,4)*(M-L)
    assert e==Fraction(9,448) and 2*e<Fraction(1,8) and 8*(Fraction(1,2)-2*e)==Fraction(103,28)>M
    return dict(raw_classes=len(groups),surviving_raw_records=sum(groups[key] for key in allowed),surviving_classes=len(allowed),old_classes=14,secondary_triangle_classes=48,triangle_supports=59,old_projected_integer_prices=132,boundary_book_upper=str(L),extra_prices=len(extras),extra_prices_sha=h(extra_path.read_bytes()) if extras else None)

def finish(work,receipt,extra_path):
    receipt.update(classify(work,extra_path))
    receipt.update(pin=PIN,cutoff=str(L),quotient_ranks=[1,2,3,4,5])
    (work/"low-verified.json").write_text(json.dumps(receipt,sort_keys=True)+"\n")
    print(json.dumps(receipt,sort_keys=True),flush=True)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("work",type=Path)
    p.add_argument("--quotients",type=Path,help="reuse the fingerprinted quotient output of the high verifier")
    p.add_argument("--extra-prices",type=Path,default=Path(__file__).with_name("extra-prices.json"))
    args=p.parse_args()
    assert __debug__
    work=args.work.resolve()
    receipt=native(work,args.quotients.resolve() if args.quotients else None)
    finish(work,receipt,args.extra_prices)
if __name__=="__main__":main()
