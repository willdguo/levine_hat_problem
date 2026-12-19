"""Transport price and mask coverage within rank-six Walsh pages."""
from argparse import ArgumentParser
from pathlib import Path

import numpy as np

import batch_polar
import fixed_space
import polar_linear
import polar_price
import image_walsh
import section_batch
import star_walsh as star
from fixed_signed import stabilizer
from middle_rows import bases, span
from orbit_walsh import _moves
from rank4.rotations import move, rot


# Price positions proposed by sampling 1,600 uncovered addresses per
# step, with each successful price credited on the entire orbit.
SHORTLIST = {
    51: [285, 2659, 21, 1148, 182, 0, 1216, 2518, 2531, 425, 415, 2517, 3215, 910, 1354,
         2529, 2579, 2580, 177, 1145, 2584, 2639, 1245, 1368, 2726, 3033, 299, 2597, 1163, 2644],
    52: [21, 2659, 1148, 285, 0, 2518, 425, 2669, 2517, 1216, 3215, 910, 2531, 182, 2612, 1238,
         2529, 1354, 3351, 415, 2644, 3354, 2890, 2582, 3209, 177, 2726, 1163, 3033, 1202, 538, 2580],
    53: [21, 2659, 1148, 415, 2518, 1216, 2669, 529, 2531, 2519, 182, 2529, 177, 2517, 425, 1354,
         910, 3354, 2585, 459, 505, 1386, 1245, 2655, 2582, 1164, 3209, 2644, 1214, 299, 538, 573],
    55: [21, 2659, 1148, 285, 529, 0, 3211, 3215, 2529, 182, 1216, 2531, 1179, 177, 1269, 524,
         1238, 2584, 415, 2726, 2612, 1146, 500, 1245, 530, 2589, 2655, 1231, 1370, 2930, 2580, 3039],
}


# Retain the complete price bank above so that each price keeps its
# index across images. Within an image, remove prices whose last
# uncovered orbits can instead use the cheaper parity obstruction.
CORE = {
    51: [2, 4, 5, 7, 8, 9, 10, 11, 13, 14, 15, 18],
    52: [0, 4, 5, 7, 11, 12, 13, 15, 16, 17, 19, 20, 22, 24, 25, 30],
    53: [0, 3, 4, 6, 7, 8, 9, 10, 11, 12, 15, 16, 18, 20, 21, 22, 23, 27, 29, 31],
    55: [0, 1, 4, 5, 6, 8, 9, 11, 12, 13, 16, 17, 19, 24, 30],
}


def _actions(k, words):
    """Describe the change on cuts and the inverse transpose on equations."""
    address = {v: j for j, v in enumerate(words)}
    group = stabilizer(6, k)
    for g, moved in zip(group, move(words, group), strict=True):
        table = [address[v] for v in moved]
        inv = np.argsort(table)
        dual = [sum(((z & int(inv[1 << j])).bit_count() % 2) << j
                    for j in range(10)) for z in range(1024)]
        steps = _moves([table[1 << j] for j in range(10)])
        yield f"⟨{rot[g]}, {steps}⟩", dual


def _affine(shift, columns):
    steps = _moves(columns)
    toggles = [j for j in range(len(columns)) if (shift >> j) & 1]
    return f"{steps}, {toggles}"


def _values(shift, columns):
    result = np.full(1 << len(columns), shift, dtype=np.int32)
    for j, v in enumerate(columns):
        result[1 << j : 2 << j] = result[:1 << j] ^ v
    return result


def _lifts(actions, ss):
    """Compute the affine maps stabilizing a particular syndrome image."""
    labels = span(ss)
    d = 6 * len(ss)
    for action, dual in actions:
        order = {dual[s] % 16: j for j, s in enumerate(labels)}
        if not all(s in order for s in ss):
            continue

        def image(x):
            out = 0
            for i, s in enumerate(ss):
                j = order[s]
                normal = labels[j]
                for h in range(len(ss)):
                    if (j >> h) & 1:
                        normal ^= ((x >> (6*h)) & 63) << 4
                out |= (dual[normal] >> 4) << (6*i)
            return out

        shift = image(0)
        columns = [image(1 << j) ^ shift for j in range(d)]
        yield f"⟨{action}, {_affine(shift, columns)}⟩", shift, columns


def _high(a):
    return sum(((a >> (6*j + 4)) & 3) << (2*j) for j in range(4))


def _pages(actions):
    rows, specs = [], []
    for lift, offset, columns in _lifts(actions, [1, 2, 4, 8]):
        if any(_high(col) for j, col in enumerate(columns) if j % 6 < 4):
            continue
        bits = [_high(col) for j, col in enumerate(columns) if j % 6 >= 4]
        rows.append(_values(_high(offset), bits))
        specs.append(f"⟨{lift}, {_affine(_high(offset), bits)}⟩")
    descend = np.array(rows) < np.arange(256)
    kept = np.flatnonzero(~descend.any(axis=0)).tolist()
    steps = []
    while descend.any():
        j = int(descend.sum(axis=1).argmax())
        steps.append(specs[j])
        descend[:, descend[j].copy()] = False
    return kept, steps


def _bits(values):
    return int.from_bytes(np.packbits(values, bitorder="little").tobytes(), "little")


def _closure(rows, specs, visible):
    used, steps = {}, []
    while not visible.all():
        missing = ~visible
        best = max(range(len(rows)), key=lambda j: (
            int((visible[rows[j]] & missing).sum()) * (2 if j in used else 1), -len(specs[j])))
        gained = visible[rows[best]]
        if not (gained & missing).any():
            raise ValueError("uncovered affine orbit")
        steps.append(used.setdefault(best, len(used)))
        visible |= gained
    return [specs[j] for j in used], steps


def selection(actions, pinned, receipts):
    def choose(p, f, xs, reused):
        ss = bases()[p]
        rows, specs = [], []
        for lift, offset, columns in _lifts(actions, ss):
            rows.append(_values(offset, columns))
            specs.append(lift)
        canonical = np.minimum.reduce(rows)
        if len(ss) == 3:
            prices = SHORTLIST[p]
        else:
            prices, _ = star.select(f, xs, reused)
        visible = np.zeros(xs.shape[1], dtype=bool)
        prizes = []
        for i in CORE.get(p, range(len(prices))):
            paid = f[xs, prices[i]].sum(axis=0) >= 0
            visible |= paid
            prizes.append(_bits(paid))
        missing = np.ones(xs.shape[1], dtype=bool)
        missing[canonical[visible]] = False
        indices = set(map(int, np.flatnonzero(missing[canonical] &
                                                (canonical == np.arange(len(canonical))))))
        # Retain the exact keys expected by the fixed-space proofs.
        for dual in pinned:
            if len(dual) != (1 << len(ss)) - 1:
                continue
            tail = {v % 16: v >> 4 for v in dual}
            if all(s in tail for s in ss):
                x = sum(tail[s] << (6*i) for i, s in enumerate(ss))
                indices.discard(int(canonical[x]))
                indices.add(x)
        seeds = np.array(sorted(indices), dtype=np.int32)
        visible[seeds] = True
        used, steps = _closure(rows, specs, visible)
        print(f"image {p}: {len(prizes)} prices, {len(seeds)} seeds, {len(steps)} moves", flush=True)
        receipts[p] = prizes, sum(1 << int(x) for x in seeds), used, steps
        return prices, seeds
    return choose


def proposal(rows, weights, k, pinned, page_scores=None):
    actions = list(_actions(k, star.cuts(rows[6,k][1])))
    pages, moves = _pages(actions)
    omitted = image_walsh.schedule(6, k, 67, pinned)
    receipts, pivots = {}, {}
    data = star.propose(rows, weights, 6, k, 4, page_pivots=pivots, omitted=omitted,
                        page_subset=pages, selector=selection(actions, pinned, receipts),
                        page_scores=page_scores)
    for p, ids in CORE.items():
        data[4][p] = [data[4][p][i] for i in ids]
    return data, pages, moves, omitted, receipts, pivots


ROOT = Path(__file__).resolve().parent.parent / "Levine"
PACKAGE = "Levine.ChartWalshPieces.R6K251"
SPACE = "Levine.ChartWalshPrice.Orbits6_251"


def header(*modules, space=SPACE):
    imports = "".join("import " + m + "\n" for m in modules)
    return imports + f"""
namespace {space}

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

"""


def plan_text(data):
    cost, _, certs, prices, _, _ = data
    main = ",\n  ".join(certs)
    vert = ",\n  ".join(prices)
    text = header("Levine.ChartWalshStarPacked", "Levine.ChartWalshOrbitPrices",
                  "Levine.ChartWalshPageSix", "Levine.ChartWalshRotation",
                  "Levine.ChartWalshIntervals", "Levine.Quotient.Archive.Dims6")
    return text + f"""def plan : Plan := ⟨{cost}, [
  {main}]⟩

def pool : Star.Pool := ⟨[
  {vert}]⟩

theorem valid : fastValid 6 251 plan = true := by kernel_check_true
theorem star_ok : pool.fast 6 251 = true := by kernel_check_true

theorem reject (p : FourSubspaces.Index) :
    Star.Rejects 6 251 (pool.extend plan p) p :=
  Star.rejects (Archive.dims6 251 (by decide) (by decide)) patterns6 plan pool
    (by decide +kernel) (Star.Pool.of_fast star_ok) valid p

end {SPACE}
"""


def _image_misses(data, p):
    ss = bases()[p]
    return {dual: i for dual, i in data[5].items()
            if len(dual) == (1 << len(ss)) - 1
            and set(ss).issubset(x % 16 for x in dual)}


def signed_text(data, d, pinned):
    """One shared price covers all signed residues in each dimension."""
    from random import Random
    words = data[1]
    weights = polar_price.PRICES[1]
    budget = {1:72, 2:32, 3:8}[d]

    def choose(address, short):
        assert short
        cuts = list(address)
        cost = sum(5*polar_price.losses(weights, v)[0] - 16*sum(weights) for v in cuts)
        assert cost <= 5*budget
        best = None
        for trial in range(6):
            if trial:
                Random(trial).shuffle(cuts)
            paid, groups = polar_linear.extend(cuts, [], budget,
                                               lambda v:polar_price.losses(weights,v))
            if 5 * (budget - paid) >= cost and (best is None or len(groups) < len(best)):
                best = groups
            if len(groups) == budget//8 and paid <= 0:
                break
        if best is None:
            raise ValueError("insufficient signed budget")
        return weights, best

    records = {}
    for dual in data[5]:
        if (len(dual) == (1 << d) - 1 and dual not in pinned
                and batch_polar.conflict(words, dual) is None):
            _, record = section_batch._record(words, dual, choose, shared=True)
            records[dual] = record
    pointers = {}
    name = SPACE + f".Rates{d}"
    text = header(PACKAGE+"Plan", "Levine.PolarSectionScores", "Levine.ChartWalshTickets",
                  space=name)
    text += section_batch._packets(6, 251, words, records, pointers, 256, "signed",
                                    priced_packets=True)
    text = text.replace("private def signed :=", "def signed :=")
    text = text.replace("private theorem signed_ok", "theorem signed_ok")
    return text + f"end {name}\n", pointers


def _guard(p, words, misses, pinned, pointers):
    d = len(bases()[p])
    space = SPACE + f".Image{p}"
    fixed = [dual for dual in pinned if dual in misses]
    imports = [PACKAGE+f"Rates{d}", "Levine.PolarBatchData"]
    if fixed:
        imports.append("Levine.FixedSpaces.Chart6_251Relabel")
    out = header(*imports, space=space)
    other = {dual: 0 for dual in misses if dual not in fixed}
    impossible = [dual for dual in other if dual not in pointers]
    evidence = batch_polar.produce(6, 251, words, impossible).replace("guard", "impossible")
    for i,dual in enumerate(impossible):
        other[dual] = 2*i
    for dual in other:
        if dual in pointers:
            other[dual] = 2*pointers[dual]+1
    evidence += f"""private def guard := Pivot.Spaces.alternate impossible Rates{d}.signed

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate impossible_ok Rates{d}.signed_ok

"""
    if fixed:
        body = "namespace Remainder\n\n" + evidence + "end Remainder\n\n"
        evidence = fixed_space.branch_guard(6, 251, body, fixed, other, misses)
    else:
        misses.update(other)
    return out + evidence


def _packed(values):
    return "#[" + ",\n    ".join(star.pack(values[i:i+256], 32)
                                 for i in range(0, len(values), 256)) + "]"


def _lookup(ss, misses):
    if len(ss) < 3:
        return star.addresses(6, ss, misses, True)
    # A small displacement per bucket yields a collision-free lookup
    # without allocating an array of all 262,144 addresses.
    buckets = [[] for _ in range(1 + len(misses)//3)]
    for dual, pointer in misses.items():
        tail = {v % 16: v >> 4 for v in dual}
        a = sum(tail[s] << (6*j) for j,s in enumerate(ss))
        buckets[a % len(buckets)].append((a, pointer))
    for n in range(2*len(misses)+1, 1<<18):
        shifts = [0]*len(buckets)
        table = [None]*n
        for i in sorted(range(len(buckets)), key=lambda j: -len(buckets[j])):
            group = buckets[i]
            if len({a % n for a,_ in group}) != len(group):
                break
            for shift in range(n):
                if all(table[(a+shift) % n] is None for a,_ in group):
                    shifts[i] = shift
                    for a,v in group:
                        table[(a+shift) % n] = v
                    break
            else:
                break
        else:
            for i,group in enumerate(buckets):
                assert all(table[(a+shifts[i])%n] == v for a,v in group)
            array = _packed([v or 0 for v in table])
            return (f"fun j => readGuide {array} "
                    f"((j + readGuide {_packed(shifts)} (j % {len(buckets)})) % {n})")
    raise ValueError("failed to construct a compact address lookup")


def _regions(d, seed):
    output = []

    def region(depth, offset, z):
        name = f"region{depth}_{offset}"
        proof = "by kernel_check_true"
        if z.bit_count() > 80:
            width = 1 << (depth-1)
            left = region(depth-1, offset, z % (1 << width))
            right = region(depth-1, offset+width, z >> width)
            proof = (f"by\n  apply Symmetry.combine (depth:={depth-1})\n"
                     f"  · exact {left}\n  · exact {right}")
        output.append(f"""private theorem {name} :
    Symmetry.checked 6 scheme guard address {depth} {offset} {hex(z)} = true := {proof}

""")
        return name

    final = region(d, 0, seed)
    return "".join(output), final


def image_text(data, p, receipt, pinned, pointers):
    _, words, _, _, choices, _ = data
    prizes, seed, specs, steps = receipt
    ss = bases()[p]
    d = 6*len(ss)
    misses = _image_misses(data, p)
    assert len(misses) == seed.bit_count() and len(choices[p]) == len(prizes)
    output = [_guard(p, words, misses, pinned, pointers), f"""private def scheme : Scheme {d} := {star.routes(6,ss)}

private theorem sv : scheme.valid 6 {p} = true := by kernel_check_true
private theorem basis_ok : Symmetry.readsBasis 6 scheme = true := by kernel_check_true

private def address : ℕ → ℕ := {_lookup(ss,misses)}

"""]
    regions, final = _regions(d, seed)
    output += [regions, f"""private def seeds : ℕ := {hex(seed)}
private theorem guarded : Symmetry.Sealed 6 251 scheme seeds :=
  Symmetry.seal_guard patterns6 guard_ok {final}

"""]
    z, sealed = "seeds", "guarded"
    stride = 3 if d == 18 else 8
    for i in range(0, len(prizes), stride):
        paid = 0
        for amount in prizes[i:i+stride]:
            paid |= amount
        output.append(f"""private def cash{i} : ℕ := {hex(paid)}

private theorem earned{i} :
    Symmetry.earned rotation6 scheme (pool.extend plan {p}) {choices[p][i:i+stride]} cash{i} = true :=
  by kernel_check_true

private theorem seal{i} : Symmetry.Sealed 6 251 scheme cash{i} :=
  Symmetry.seal_price (rot:=rotation6) rotation6_ok patterns6 sv basis_ok (reject {p}) earned{i}

""")
        z, sealed = f"({z} ||| cash{i})", f"(Symmetry.join {sealed} seal{i})"
    for i, spec in enumerate(specs):
        output.append(f"private def move{i} : Symmetry.Lift 6 {d} := {spec}\n")
    chain = ", ".join(f"move{i}" for i in steps)
    output.append(f"""
private def steps : List (Symmetry.Lift 6 {d}) := [{chain}]

private theorem validSteps : steps.all (Symmetry.Lift.valid 251 scheme) = true :=
  by kernel_check_true

private def start := {z}

private theorem initial : Symmetry.Sealed 6 251 scheme start :=
  {sealed}

private theorem coverage : Symmetry.complete start steps = true := by kernel_check_true

theorem passed : Star.Redirect 6 251 (pool.extend plan {p}) {p} :=
  Symmetry.redirect patterns6 sv initial validSteps coverage

end {SPACE}.Image{p}
""")
    return "".join(output)


def page_texts(data, pages, moves, pivots, scores):
    """One checked page per interval. Other pages descend by transport."""
    import orbit_pages
    space = SPACE + ".Image66"
    words, choices = data[1], dict(data[4])
    misses = {d:i for i,d in enumerate(_image_misses(data, 66))}
    base = header(PACKAGE+"Plan", "Levine.PolarBatchData", "Levine.LocalDoubleGridLayouts",
                  space=space)
    base += batch_polar.produce(6, 251, words, list(misses))
    for y in range(256):
        choices.setdefault((66, y), [])
    all_pivots = {y:pivots.get(y, []) for y in range(256)}
    shared = star.page_proof(6, choices, misses, all_pivots, words, 251, True, True)
    prefix, test = shared.split("private def checkPage :=\n", 1)
    dispatched = test.split("\n\n", 1)[0]
    actions = ",\n  ".join(moves)
    base += prefix + f"""
private def steps : List (Symmetry.PageMove 6 24 8) := [
  {actions}]

private theorem step_ok : steps.all (Symmetry.PageMove.valid 251 layout scheme) = true :=
  by kernel_check_true

def checkPage := Symmetry.dispatch steps (
{dispatched})

theorem redirect_of_pages (yes : Segment checkPage 0 256) :
    Star.Redirect 6 251 (pool.extend plan 66) 66 := by
  have safe : Pivot.Spaces.Safe 6 251 (Symmetry.addressGate 6 scheme) :=
    LocalDoubleCut.Six.Page.safe_by_descent (rot:=grid4.rotate) layout4.rotate patterns6
      columns layout scheme lastPlan pagePrices pivots guard address
      columns_ok routes_ok order split_ok inverse (by kernel_check_true)
      (reject 66) guard_ok steps step_ok yes
  exact Star.Redirect.other safe (Symmetry.resolved patterns6 order)

end {space}
"""
    yield "Pages", base
    yield from orbit_pages.pieces(data, pages, moves, pivots, scores)


def _bundle(ps):
    """Share the large import header across several independent small images."""
    ps = tuple(ps)
    if ps == (4, 8):
        return "FixedLines"
    if ps == (17, 18, 23, 24, 29):
        return "Planes"
    if ps == (52, 53, 55):
        return "Hyperplanes"
    if len(ps) == 1:
        return f"Image{ps[0]}"
    raise ValueError(f"unexpected image group {ps}")


def _groups(d):
    return {1: [(1,), (2,), (4, 8)],
            2: [(16,), (17, 18, 23, 24, 29)],
            3: [(51,), (52, 53, 55)],
            4: [(66,)]}[d]


def _join(texts):
    imports = []
    chunks = []
    for text in texts:
        header, body = text.split("\n\nnamespace ", 1)
        if header not in imports:
            imports.append(header)
        chunks.append("namespace " + body)
    return "\n".join(imports) + "\n\n" + "\n".join(chunks)


def chart_text(data, omitted):
    """All kept nonzero images use an imported Redirect. The remaining
    zero image is a single fixed-space proof.
    """
    kept = [p for p in range(1, 67) if p not in omitted]
    groups = [group for d in range(1, 5) for group in _groups(d)]
    assert kept == [p for group in groups for p in group]
    imports = [PACKAGE+_bundle(group) for group in groups] + [
        "Levine.ChartWalshImageCases", "Levine.FixedSpaces.Chart6_251Relabel"]
    text = header(*imports, space="Levine.ChartWalshPrice.SignedPivot6_251")
    assert not data[4][0] and () in data[5]
    hints = [0]*67
    i = 0
    for bit in reversed(range(6)):
        hints[i] = (1 << bit) + 256*len(hints)
        i = len(hints)
        hints.append(0)
    hints[i] = 256
    text += f"""open Orbits6_251

private def guard := GraphCutSpan.Fixed.gate FixedSpaces.Row6_251_.target

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  FixedSpaces.Row6_251_.safe

private def bank : Star.Bank := fun _ => ⟨0, none⟩
private def hints : Guide := #[{star.pack(hints,32)}]

"""
    redirects = {p:f"Orbits6_251.Image{p}.passed" for p in kept}
    return text + image_walsh.finish(6, 251, data[1], omitted, {}, "rotation6",
                                     "rotation6_ok", redirects=redirects)


def sources(rows, weights):
    pinned = [(), (36,), (52,), (136,)]
    if set(fixed_space.FIXED.get((6, 251), pinned)) != set(pinned):
        raise ValueError("different fixed-space list for 6/251")
    scores = {}
    data, pages, moves, omitted, receipts, pivots = proposal(rows, weights, 251, pinned, scores)
    prefix = "ChartWalshPieces/R6K251"
    yield prefix+"Plan.lean", plan_text(data)
    for d in range(1,4):
        text, pointers = signed_text(data, d, pinned)
        yield prefix+f"Rates{d}.lean", text
        for group in _groups(d):
            text = _join(image_text(data, p, receipts[p], pinned, pointers) for p in group)
            yield prefix+_bundle(group)+".lean", text
    for name, text in page_texts(data, pages, moves, pivots, scores):
        yield prefix+name+".lean", text
    yield "ChartWalshData/SignedPivot6_251.lean", chart_text(data, omitted)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart", choices=["6/251"])
    parser.add_argument("--out", type=Path, default=ROOT)
    parser.add_argument("--check", action="store_true", help="compare every source without rewriting")
    args = parser.parse_args()
    for name, text in sources(*star.data()):
        path = args.out / name
        if args.check:
            if path.read_text() != text:
                raise ValueError(f"source differs: {name}")
        else:
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_text(text)
        print(name, flush=True)


if __name__ == "__main__":
    main()
