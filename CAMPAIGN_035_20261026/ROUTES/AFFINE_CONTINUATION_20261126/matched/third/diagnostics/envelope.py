"""Exact conditional-score coverage from saved rational bounds, without rebuilding models."""

import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass
from fractions import Fraction as F
import gzip
import hashlib
import heapq
import json
import os
from pathlib import Path

HERE = Path(__file__).resolve().parent
TARGET = F(201, 320)
DOMAIN = (F(8500), F(8650), F(1, 2), F(1))


def rational(value):
    if isinstance(value, bool) or not isinstance(value, (str, int, F)):
        raise ValueError(f"Expected an integer or an exact rational string: {value!r}")
    return F(value)


def box4(values):
    if not isinstance(values, (tuple, list)) or len(values) != 4:
        raise ValueError(f"Expected a rectangle: {values!r}")
    l, r, p, q = map(rational, values)
    if l > r or p > q:
        raise ValueError(f"Reversed rectangle endpoints: {values!r}")
    return l, r, p, q


def intersect(box, domain):
    l, r, p, q = box
    a, b, c, d = domain
    clipped = max(l, a), min(r, b), max(c, p), min(q, d)
    return clipped if clipped[0] <= clipped[1] and clipped[2] <= clipped[3] else None


def packed_box(box):
    return [int(v) if i < 2 and v.denominator == 1 else str(v) for i, v in enumerate(box)]


@dataclass(frozen=True)
class Leaf:
    identifier: str
    key: str
    box: tuple
    upper: F
    method: str
    attempt: object
    digest: str = ""
    source_index: object = None


@dataclass(frozen=True)
class Donor:
    identifier: str
    key: str
    box: tuple
    cap: object = None


@dataclass(frozen=True)
class Span:
    left: F
    right: F
    closed_left: bool
    closed_right: bool

    def representative(self):
        return (self.left + self.right) / 2

    def as_list(self):
        return [str(self.left), str(self.right), self.closed_left, self.closed_right]


def atoms(cuts):
    points = sorted(set(cuts))
    for i, p in enumerate(points):
        yield Span(p, p, True, True)
        if i + 1 < len(points):
            yield Span(p, points[i + 1], False, False)


def append_piece(result, span, value):
    if result and result[-1][1] == value:
        last = result[-1][0]
        if last.right == span.left and (last.closed_right or span.closed_left):
            result[-1] = (Span(last.left, span.right, last.closed_left, span.closed_right), value)
            return
    result.append((span, value))


def density_profile(leaves, low, high):
    starts, ends = defaultdict(list), defaultdict(list)
    for leaf in leaves:
        starts[leaf.box[2]].append(leaf)
        ends[leaf.box[3]].append(leaf)
    cuts = sorted({low, high} | starts.keys() | ends.keys())
    at_bound = {}
    heap = []
    result = []

    def price():
        while heap and heap[0] not in at_bound:
            heapq.heappop(heap)
        if not heap:
            return None, ()
        best = heap[0]
        return best, tuple(sorted(at_bound[best]))

    for i, y in enumerate(cuts):
        for leaf in starts[y]:
            if leaf.upper not in at_bound:
                at_bound[leaf.upper] = set()
                heapq.heappush(heap, leaf.upper)
            at_bound[leaf.upper].add(leaf.identifier)
        append_piece(result, Span(y, y, True, True), price())
        for leaf in ends[y]:
            witnesses = at_bound[leaf.upper]
            witnesses.remove(leaf.identifier)
            if not witnesses:
                del at_bound[leaf.upper]
        if i + 1 < len(cuts):
            append_piece(result, Span(y, cuts[i+1], False, False), price())
    return tuple(result)


def profile(leaves, domain=DOMAIN):
    """Return the exact minimum and all minimizers on every point of the closed domain."""
    l, r, p, q = domain
    clipped = []
    ids = set()
    for leaf in leaves:
        if leaf.identifier in ids:
            raise ValueError(f"Duplicate receipt ID: {leaf.identifier}")
        ids.add(leaf.identifier)
        b = intersect(leaf.box, domain)
        if b is not None:
            clipped.append(Leaf(leaf.identifier, leaf.key, b, leaf.upper,
                                leaf.method, leaf.attempt, leaf.digest, leaf.source_index))
    xcuts = {l, r} | {x for leaf in clipped for x in leaf.box[:2]}
    result = []
    for span in atoms(xcuts):
        x = span.representative()
        active = [leaf for leaf in clipped if leaf.box[0] <= x <= leaf.box[1]]
        append_piece(result, span, density_profile(active, p, q))
    return result


def read_leaves(folder, target, input_digest=None):
    if not folder.is_dir():
        raise ValueError(f"Receipt directory does not exist: {folder}")
    leaves = []
    for path in sorted(folder.glob("*.json")):
        data = path.read_bytes()
        row = json.loads(data)
        if input_digest is not None and row.get("inputs") != input_digest:
            raise ValueError(f"{path.name}: source manifest identity mismatch")
        upper = rational(row["upper"])
        if not isinstance(row["passed"], bool) or row["passed"] != (upper <= target):
            raise ValueError(f"{path.name}: passed does not agree with its bound and target")
        if "target" in row and rational(row["target"]) != target:
            raise ValueError(f"{path.name}: unexpected target")
        leaves.append(Leaf(path.stem, row["key"], box4(row["box"]), upper,
                           row["method"], row["attempt"], hashlib.sha256(data).hexdigest(), row.get("source_index")))
    return leaves


def archive_box(key):
    parts = list(map(int, key.split("/")))
    if len(parts) not in (5, 6) or parts[3] <= 0 or len(parts) == 6 and parts[5] <= 0:
        raise ValueError(f"Expected an archived rectangle key: {key}")
    return box4([parts[0], parts[1], F(parts[2], parts[3]),
                 F(parts[4], parts[5]) if len(parts) == 6 else parts[4]])


def read_donors(path, old_cap=None):
    if path is None:
        return {}, None
    data = path.read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    doc = json.loads(gzip.decompress(data) if path.suffix == ".gz" else data)
    if isinstance(doc, dict) and isinstance(doc.get("leaves"), list):
        if old_cap is not None and old_cap != rational(doc["target"]):
            raise ValueError("Requested prior cap disagrees with the donor packet target")
        old_cap = rational(doc["target"])
        doc = doc["leaves"]
    elif isinstance(doc, dict) and isinstance(doc.get("keys"), list):
        doc = doc["keys"]
    elif isinstance(doc, dict):
        doc = [dict(key=k,box=v) for k,v in doc.items()]
    result = {}
    for i, item in enumerate(doc):
        if isinstance(item, str):
            key, box = item, archive_box(item)
        else:
            key, box = item["key"], box4(item["box"])
        identifier = f"donor:{i}"
        result[identifier] = Donor(identifier,key,box,old_cap)
    return result, digest


def _witnesses(x, y, donors):
    return sorted(k for k, d in donors.items()
                  if d.box[0] <= x <= d.box[1] and d.box[2] <= y <= d.box[3])


def evaluate(leaves, *, donors=None, domain=DOMAIN, target=TARGET, top=12):
    if top < 0:
        raise ValueError("top must be nonnegative")
    domain = box4(domain)
    target = rational(target)
    donors = {} if donors is None else donors
    layers = profile(leaves, domain)
    slabs, weaknesses, holes = [], {}, []
    conditional_max = None
    passed_area = priced_area = F(0)
    envelope = []
    source_keys = {leaf.key for leaf in leaves}
    winning = defaultdict(int)
    for x, ys in layers:
        finite = []
        unresolved = missing = False
        density_runs = []
        for y, (upper, ids) in ys:
            area = (x.right - x.left) * (y.right - y.left)
            example = [str(x.representative()), str(y.representative())]
            region = {"m": x.as_list(), "p": y.as_list(), "point": example}
            density_runs.append([y.as_list(), None if upper is None else str(upper), list(ids)])
            if upper is None:
                missing = unresolved = True
                holes.append((area, region))
                continue
            finite.append(upper)
            priced_area += area
            for leaf in ids:
                winning[leaf] += 1
            if conditional_max is None or upper > conditional_max:
                conditional_max = upper
            if upper <= target:
                passed_area += area
                continue
            unresolved = True
            group = weaknesses.setdefault((upper, ids), dict(area=F(0), pieces=0, largest=None))
            group["area"] += area
            group["pieces"] += 1
            if group["largest"] is None or area > group["largest"][0]:
                group["largest"] = area, region
        envelope.append({"m": x.as_list(), "density_runs": density_runs})
        worst = max(finite) if finite else None
        append_piece(slabs, x, (not missing, not unresolved, None if missing else worst))
    by_status = []
    for x, (priced, complete, _) in slabs:
        append_piece(by_status, x, (priced, complete))
    ranked = sorted(weaknesses.items(), key=lambda s: (-s[0][0], -s[1]["area"], s[0][1]))
    obstructions = []
    for (upper, ids), values in ranked[:top]:
        region = values["largest"][1]
        x, y = map(F, region["point"])
        obstructions.append(dict(best_upper=str(upper), excess=str(upper-target), witness_ids=list(ids),
                                 pieces=values["pieces"], area=str(values["area"]), example=region,
                                 donors_at_example=_witnesses(x, y, donors)))
    holes.sort(key=lambda x: -x[0])
    gaps = []
    for area, region in holes[:top]:
        x,y=map(F,region["point"])
        gaps.append(dict(area=str(area), example=region, donors_at_example=_witnesses(x,y,donors)))
    full_pricing = not holes
    full_target = full_pricing and not weaknesses
    worst = conditional_max if full_pricing else None
    value = max(target, worst) if worst is not None else None
    area = (domain[1]-domain[0])*(domain[3]-domain[2])
    summary = dict(
        signed_target=str(target), domain=packed_box(domain), receipt_count=len(leaves),
        source_keys=len(source_keys), supplied_donors=len(donors), full_domain_priced=full_pricing,
        full_domain_at_target=full_target,
        conditional_minimax=None if worst is None else str(worst),
        band_signed_bound=None if value is None else str(value),
        band_probability_bound=None if value is None else str((5+value)/16),
        highest_finite_best=None if conditional_max is None else str(conditional_max),
        area_at_target=str(passed_area), area_priced=str(priced_area), domain_area=str(area),
        status_slabs=[dict(m=x.as_list(), all_densities_priced=s[0], all_densities_at_target=s[1])
                      for x,s in by_status],
        minimax_slabs=[dict(m=x.as_list(), conditional_minimax=None if s[2] is None else str(s[2]))
                       for x,s in slabs],
        bottleneck_groups=len(weaknesses), top_obstructions=obstructions,
        unpriced_pieces=len(holes), top_unpriced=gaps,
        receipt_ids_at_finite_maximum=sorted({i for _,ys in layers for _,(u,ids) in ys
                                             if u is not None and u==conditional_max for i in ids}),
    )
    index = {x.identifier: dict(key=x.key, method=x.method, attempt=x.attempt, box=packed_box(x.box),
                                upper=str(x.upper), sha256=x.digest, source_index=x.source_index, winning_pieces=winning[x.identifier])
             for x in leaves}
    return summary, dict(domain=packed_box(domain), signed_target=str(target), receipts=index, profiles=envelope)


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(f".{path.name}.{os.getpid()}.tmp")
    with temp.open("wb") as out:
        out.write(data)
        out.flush()
        os.fsync(out.fileno())
    os.replace(temp,path)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--receipts",type=Path,default=HERE.parent/"receipts")
    default_packet=HERE.parents[1]/"stronger"/"proof_packet"/"central_6284.json.gz"
    parser.add_argument("--donors",type=Path,help="Prior compressed packet or lightweight donor geometry")
    parser.add_argument("--donor-cap",type=F,help="Unconditional prior cap for a geometry-only donor list")
    parser.add_argument("--out",type=Path,default=HERE/"output")
    parser.add_argument("--target",type=F,default=TARGET)
    parser.add_argument("--top",type=int,default=12)
    args=parser.parse_args()
    if args.out.resolve()==args.receipts.resolve():
        parser.error("Choose a diagnostic output directory separate from the receipts")
    input_file=args.receipts.parent/"inputs.json"
    config=None
    input_digest=None
    if input_file.is_file():
        raw=input_file.read_bytes()
        config=json.loads(raw)
        if rational(config["target"])!=args.target:
            parser.error("Target disagrees with the receipt input manifest")
        input_digest=hashlib.sha256(raw).hexdigest()
    donor_file=args.donors
    if donor_file is None and config is not None and "donor_packet" in config:
        donor_file=default_packet
    donors,donor_digest=read_donors(donor_file,args.donor_cap)
    if config is not None and "donor_packet" in config and donor_digest!=config["donor_packet"]:
        parser.error("Donor packet does not match the source manifest")
    leaves=read_leaves(args.receipts,args.target,input_digest)
    from dataclasses import replace
    extra_identity={}
    for group in ('intervals','oriented-22','oriented-30','oriented-32'):
        extra_receipts=args.receipts.parent/group/'receipts'
        if not extra_receipts.is_dir() or config is None:continue
        extra_raw=(extra_receipts.parent/'inputs.json').read_bytes()
        extra_cfg=json.loads(extra_raw)
        assert extra_cfg['inputs']==input_digest and rational(extra_cfg['target'])==args.target
        extra_identity[group]=hashlib.sha256(extra_raw).hexdigest()
        for f in extra_receipts.glob('*.json'):
            rec=json.loads(f.read_bytes())
            assert rec['source']==extra_identity[group] and rec['key']=='adaptive-detail40'
        leaves.extend(replace(v,identifier=group+':'+v.identifier)
                      for v in read_leaves(extra_receipts,args.target,input_digest))
    seen=set()
    for leaf in leaves:
        if leaf.source_index is None or not donors:
            continue
        name=f"donor:{leaf.source_index}"
        if name not in donors or donors[name].key!=leaf.key:
            raise ValueError(f"Donor index/key mismatch in {leaf.identifier}")
        seen.add(name)
    summary,observed=evaluate(leaves,donors=donors,target=args.target,top=args.top)
    envelope={"new_attempts":observed}
    summary.update(receipt_inputs_sha256=input_digest,coarse_inputs_sha256=extra_identity,donor_packet_sha256=donor_digest,
                   donor_ids_without_linked_attempt=sorted(donors.keys()-seen))
    baseline=[]
    for donor in donors.values():
        if donor.cap is None:
            continue
        if donor.cap<args.target:
            parser.error("This lower-target diagnostic requires a prior cap at least the new target")
        baseline.append(Leaf(donor.identifier,donor.key,donor.box,donor.cap,
                             "prior_unconditional","donor",donor_digest))
    if baseline:
        combined,view=evaluate([*leaves,*baseline],donors=donors,target=args.target,top=args.top)
        summary["with_prior_caps"]=combined
        envelope["with_prior_caps"]=view
    payload=gzip.compress(json.dumps(envelope,sort_keys=True,separators=(",",":")).encode(),mtime=0)
    summary["envelope_sha256"]=hashlib.sha256(payload).hexdigest()
    summary["source_sha256"]=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    write(args.out/"envelope.json.gz",payload)
    write(args.out/"summary.json",(json.dumps(summary,indent=2,sort_keys=True)+"\n").encode())
    print(f"{len(leaves)} receipts; conditional minimax {summary['conditional_minimax']}; "
          f"area at target {summary['area_at_target']} / {summary['domain_area']}; "
          f"full band at target {summary['full_domain_at_target']}.")
    print(args.out/"summary.json")


if __name__=="__main__":
    main()
