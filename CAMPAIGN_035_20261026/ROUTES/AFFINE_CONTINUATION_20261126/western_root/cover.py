"""Reprice and refine the separately assigned boxes on the western coefficient wing."""
import argparse
from fractions import Fraction as F
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import sys
import time


HERE = Path(__file__).resolve().parent
ROUTE = HERE.parent
WINGS = ROUTE / "wings/third"
EAST = ROUTE / "far/third_upper_delegated"
ASSIGNMENT_HASH = "e3fbaefc653e8fb09d70deb4c729ba57b5476c8cb9a7b15d9ceb1223619a1acb"
ASSIGNMENT_FILE = "delegated-root.json"
TARGET = F(201, 320)
DOMAIN = (8650, 8700, F(5,8), F(27,32))

for variable in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[variable] = "1"
sys.dont_write_bytecode = True
sys.path[:0] = [str(WINGS), str(EAST)]
import model
import strengthen
import high_precision
import extra_rows


def initialize(work):
    assignment = (WINGS / ASSIGNMENT_FILE).read_bytes()
    assert sha256(assignment).hexdigest() == ASSIGNMENT_HASH
    model.initialize(work)
    strengthen.init()
    sys.path.insert(0, str(ROUTE / "far/upper_delegated"))
    roster = json.loads(assignment)
    ids = roster.get("indices",roster.get("intersecting_indices"))
    assert not model.missing(*DOMAIN, [model.rect(model.leaves[i]) for i in ids])
    for i in ids:
        a, b, p, q = model.rect(model.leaves[i])
        assert DOMAIN[0] <= a < b <= DOMAIN[1] and DOMAIN[2] <= p < q <= DOMAIN[3]
    return ids


def systems(i, box, last):
    l, r, p, q = box
    mode, width = model.parameters(model.leaves[i])
    base = strengthen.make(i, l, r, p, q, mode, width, "oriented")
    yield "oriented", base
    if last != "oriented":
        yield last, extra_rows.augment(base, last, mode, F(l,10000), F(r,10000),
                                       p, q, TARGET, model.previous.count_rows,
                                       model.previous.lex_rows, model.previous.density_rows,
                                       strengthen.tail)


def fit(dual, system):
    global_rows, _, blocks, _, (_, cross_limits), _ = system
    def keep(prices, n):
        return [[idx, value] for idx, value in prices if 0 <= idx < n]
    local = ([keep(prices, len(block)) for prices, block in zip(dual[2:-1], blocks)]
             if len(dual) == len(blocks)+3 else [[] for block in blocks])
    return [keep(dual[0], len(global_rows)), keep(dual[1], global_rows.shape[1]-1),
            *local, keep(dual[-1], len(cross_limits))]


def geometry(row):
    return row["l"], row["r"], F(row["p"]), F(row["q"])


def key(i, box, kind):
    return sha256(model.admin.jsonbytes([i, *(str(x) for x in box), kind])).hexdigest()[:24]


def save(i, box, kind, upper, certificate, denominator):
    l, r, p, q = box
    data = gzip.compress(model.admin.jsonbytes(certificate), mtime=0)
    digest = sha256(data).hexdigest()
    dual = HERE / "duals" / (digest + ".json.gz")
    if not dual.exists():
        model.admin.atomic(dual, data)
    assert sha256(dual.read_bytes()).hexdigest() == digest
    mode, width = model.parameters(model.leaves[i])
    item = dict(index=i, key=model.leaves[i]["key"], l=l, r=r, p=str(p), q=str(q),
                mode=mode, width=width, method=kind, denominator=denominator,
                upper=str(upper), target=str(TARGET), dual=str(dual.relative_to(HERE)),
                dual_sha=digest, accepted=upper <= TARGET)
    folder = "receipts" if item["accepted"] else "misses"
    model.admin.atomic(HERE/folder/(key(i,box,kind)+".json"), model.admin.jsonbytes(item))
    return item


def load_rows(folder):
    return [json.loads(p.read_bytes()) for p in sorted((HERE/folder).glob("*.json"))]


def snapshot(ids, receipts):
    boxes = [geometry(h) for h in receipts]
    gaps = model.missing(*DOMAIN, boxes)
    uncovered = sum((r-l)*(q-p) for l,r,p,q in gaps)
    partial = [i for i in ids if model.missing(*model.rect(model.leaves[i]), boxes)]
    result = dict(target=str(TARGET), covered=len(ids)-len(partial), roots=len(ids),
                  receipts=len(receipts), open_indices=partial, uncovered_area=str(uncovered),
                  gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps])
    model.admin.atomic(HERE/"progress.json", model.admin.jsonbytes(result))
    return result


def read_dual(row):
    data = (HERE/row["dual"]).read_bytes()
    assert sha256(data).hexdigest() == row["dual_sha"]
    return json.loads(gzip.decompress(data)), row["denominator"]


def refine(box, depth, grid):
    if depth == 0:
        l,r,p,q=box
        if not grid:
            yield box
            return
        for a in range(l,r,grid):
            yield a,min(r,a+grid),p,q
        return
    l,r,p,q = box
    knots = (p,(p+q)/2,q)
    for a,b in zip(knots,knots[1:]):
        yield from refine((l,r,a,b), depth-1,grid)


def run(args):
    ids = initialize(args.work)
    for folder in ("receipts","duals","misses"):
        (HERE/folder).mkdir(exist_ok=True)
    receipts = load_rows("receipts")
    if args.verify:
        for row in receipts:
            i = row["index"]
            assert i in ids and F(row["target"]) == TARGET
            kind, system = list(systems(i, geometry(row), row["method"]))[-1]
            dual, den = read_dual(row)
            assert kind == row["method"]
            assert high_precision.price(system,dual,den) == F(row["upper"]) <= TARGET
        result = snapshot(ids, receipts)
        assert not result["gaps"]
        print("VERIFIED", len(receipts), flush=True)
        return
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    prior_rows = receipts + load_rows("misses")
    cache = {}
    order = sorted(ids, key=lambda i: (model.rect(model.leaves[i])[:2],
                                      model.parameters(model.leaves[i]),model.rect(model.leaves[i])[2:]))
    if args.only:
        order = [i for i in order if i in args.only]
    print("START", snapshot(ids,receipts)["covered"], "roots", flush=True)
    for i in order:
        gaps = model.missing(*model.rect(model.leaves[i]), [geometry(h) for h in receipts])
        for gap in gaps:
            for box in refine(gap,args.depth,args.grid):
                failed = HERE/"misses"/(key(i,box,args.kind)+".json")
                if failed.exists():
                    continue
                candidates = [(model.prior(i),2**22)]
                mode,_ = model.parameters(model.leaves[i])
                l,r,p,q = box
                nearby = sorted((h for h in prior_rows if h["mode"]==mode),
                                key=lambda h: abs(l+r-h["l"]-h["r"])/1000+
                                float(abs(p-F(h["p"]))+abs(q-F(h["q"]))))
                candidates.extend(read_dual(h) for h in nearby[:2])
                choices = list(systems(i,box,args.kind))
                kind,system = choices[-1]
                started = time.monotonic()
                for dual,den in candidates:
                    certificate = fit(dual,system)
                    upper = high_precision.price(system,certificate,den)
                    if upper <= TARGET:
                        break
                else:
                    print("SOLVE",i,l,r,str(p),str(q),kind,flush=True)
                    discovery = system
                    if args.prune:
                        import pruned_discovery
                        discovery,row_ids,_ = pruned_discovery.prune(system)
                    upper,certificate,den,_ = high_precision.solve(discovery,cache,TARGET,elastic=False)
                    if args.prune:
                        certificate = pruned_discovery.lift(certificate,row_ids)
                if upper <= TARGET:
                    for parent,parent_system in choices[:-1]:
                        simpler = fit(certificate,parent_system)
                        check = high_precision.price(parent_system,simpler,den)
                        if check <= TARGET:
                            kind,system,upper,certificate = parent,parent_system,check,simpler
                            break
                assert high_precision.price(system,certificate,den) == upper
                row = save(i,box,kind,upper,certificate,den)
                prior_rows.append(row)
                if row["accepted"]:
                    receipts.append(row)
                print("PASS" if row["accepted"] else "OPEN",i,str(upper),
                      round(time.monotonic()-started,2),flush=True)
        if gaps:
            state = snapshot(ids,receipts)
            print("COVERED",state["covered"],"of",len(ids),flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--kind", choices=extra_rows.LEVELS, default="common-window")
    parser.add_argument("--depth", type=int, default=0)
    parser.add_argument("--grid", type=int, default=0)
    parser.add_argument("--prune", action="store_true")
    parser.add_argument("--area", choices=("root","middle"), default="root")
    parser.add_argument("--only", type=int, nargs="+")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    if args.area == "middle":
        HERE = ROUTE/"western_root_second"
        HERE.mkdir(exist_ok=True)
        DOMAIN = (8662,8675,F(9,16),F(5,8))
        ASSIGNMENT_FILE = "delegated-root-middle.json"
        ASSIGNMENT_HASH = "6f6c6ea958b0a1b19b47c8cfea7498e2bb68fa597c8180ae3331f9a6d6c7fb3b"
    if args.area=="middle" and args.depth>0 and not args.verify:
        sys.path.insert(0,str(HERE))
        import direct40
        direct40.run(args,sys.modules[__name__])
    else:
        run(args)
