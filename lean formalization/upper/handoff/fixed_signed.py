"""Propose relabelings and signed terminal checks after a fixed-space search."""

from collections import defaultdict
from functools import cache
from pathlib import Path
import re
from argparse import ArgumentParser

import numpy as np

import fixed_space as fixed
import middle_rows as m
from rank4 import termanalyze as signed
from rank4.rotations import generators, move, rot


@cache
def stabilizer(r, k):
    generators = list(m.SIMPLEX[1:]) + [m.section(w) for w in m.entries(r)[k]]
    words = [m.section(w) ^ c for w in m.span(m.entries(r)[k]) for c in m.SIMPLEX]
    return np.flatnonzero(np.isin(move(generators, np.arange(len(rot))), words).all(1))


def locations(src, dst):
    """Use distinct positions even when two hats have the same star."""
    free = defaultdict(list)
    for i, w in enumerate(src):
        free[w].append(i)
    return fixed.pack([free[w].pop() for w in dst], 4)


def canonical(r, k, layouts):
    """Route each ordered leaf through its orbit of star multisets."""
    group = stabilizer(r, k)
    stop = 1685 if r == 5 else 1466
    local_diagrams = {}
    published = {tuple(sorted(s)): (i, s) for i, (_, s) in signed.records('sources', 1193, stop)}
    known, targets, links = {}, [], {}
    for s in layouts:
        images = move(s, group)
        keys = [tuple(row) for row in np.sort(images, axis=1).tolist()]
        key = min(keys)
        if key not in known:
            hit = next((v for v in keys if v in published), None)
            if hit is None:
                known[key] = (key, len(targets), key)
                targets.append(key)
            else:
                raw, stars = published[hit]
                known[key] = (hit, -1-raw, stars)
        target, idx, names = known[key]
        j = keys.index(target)
        turns = rot[group[j]]
        transformed = images[j].tolist()
        if idx < 0:
            proposal = signed.lookup('moves', 123, -1-idx)
            turns = turns + [(proposal >> (14 + 2*i)) & 3 for i in range((proposal >> 9) & 31)]
            code = proposal & 511
            names = signed.signature(signed.lookup("targets",194,code))[1]
            extra = turns[len(rot[group[j]]):]
            for g in extra:
                f, lo, hi, step = generators[g]
                transformed = [(x & f) | ((x & lo) << step) | ((x & hi) >> step)
                               for x in transformed]
            if r == 5 and 334 <= code < 443:
                # Keep the exact order of the published target. Data.flat checks
                # its signed records below without importing the rank-five bank.
                if names not in local_diagrams:
                    local_diagrams[names] = len(targets)
                    targets.append(names)
                code = local_diagrams[names]
            else:
                code = -1-code
        else:
            code = idx
        links[tuple(s)] = code, turns, locations(transformed, names)
    return targets, links


def cut_ids():
    ids = {}
    for path in sorted((signed.p / 'LowSignedSheets').glob('Part*.lean')):
        part = int(path.stem[4:])
        tags = re.findall(r'entry(\d+)', path.read_text().split(' := #[')[-1])
        ids.update((int(c), 256*part+i) for i, c in enumerate(tags))
    for path in sorted((signed.p / 'RankFourSigned').glob('Cuts*.lean')):
        part = int(path.stem[4:])
        tags = re.findall(r'private def c(\d+)', path.read_text())
        ids.update((int(c), 2048+64*part+i) for i, c in enumerate(tags))
    return ids


def certificate_sources(names):
    """Use the catalogue's own certificates for every published layout."""
    first = {}
    for j, (_, s) in signed.sigs:
        first.setdefault(s, j)
    rep = {j: first[s] for j, (_, s) in signed.sigs}
    needed = {rep[j] for j in names}
    imports, found = set(), set()
    for path in sorted((signed.p / 'RankFourSigned').glob('Terminals*.lean')):
        overlap = needed & set(map(int, re.findall(r'^def terminal(\d+)', path.read_text(), re.M)))
        if overlap:
            imports.add("Levine.RankFourSigned." + path.stem)
            found |= overlap
    assert found == needed
    return imports, {j: rep[j] for j in names}


def source(imports, ns, body):
    header = "".join(f"import {x}\n" for x in sorted(imports))
    return header + f"""
namespace Levine.FixedSpaces.{ns}
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

{body.rstrip()}

end Levine.FixedSpaces.{ns}
"""


# Integer solutions of the orientation LP on charts 39, 234, 309 and 1030. Any of these
# proposals can be discarded without affecting the checker's soundness.
EXTRA_PRICES = [
    (2, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 2, 1, 0),
    (2, 1, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 2, 1, 0),
    (1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0),
    (2, 0, 0, 0, 2, 0, 0, 1, 0, 0, 0, 3, 0, 1, 0),
    (17, 0, 3, 0, 7, 0, 1, 4, 0, 0, 0, 8, 0, 4, 0),
    (2, 13, 6, 3, 4, 0, 0, 0, 2, 0, 0, 0, 2, 1, 0),
    (0, 5, 19, 1, 9, 0, 2, 0, 0, 0, 0, 0, 0, 4, 0),
    (0, 1, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0),
    (1, 0, 0, 2, 0, 3, 0, 2, 1, 0, 0, 2, 0, 1, 0),
]


def extra_price(stars, z):
    _, _, cuts, neg = signed.local(stars)
    scores = signed.bits(cuts[:,None] & (neg[:,None] ^ signed.O[z] ^ signed.qs), 15) @ signed.M.T
    for weights in EXTRA_PRICES:
        values = scores @ weights
        if 5 * (values.max(1) - values.min(1)).sum() <= 16 * len(cuts) * sum(weights):
            return weights
    raise ValueError(f"no orientation certificate for {stars}, {z}")


def diagram_links():
    """A single star list can have multiple published sign indices."""
    result = defaultdict(dict)
    for j, (z, stars) in signed.records('targets', 334, 443):
        result[stars][z] = j
    return result


def tag_array(ids, compact):
    """Recognize index arrays obtained by taking XORs of vertex labels."""
    if compact:
        values, labels = [0], []
        while len(values) < len(ids):
            labels.append(ids[len(values)])
            values.extend([x ^ labels[-1] for x in values])
        if values == ids:
            return f"RankThreeLowModel.cuts {labels}"
    return f"#{ids}"


def individual(targets, links=None):
    """Only signs not closed by the uniform inequality need extra prices."""
    links = links or {}
    prices, specials = {}, []
    for stars in targets:
        expected = links.get(stars, {})
        report = signed.analyze(stars, expected)
        weights = {z: tuple(map(int, signed.weights[i])) for z, i in report["prices"].items()}
        weights.update((z, extra_price(stars, z)) for z in report["fails"])
        assert sorted(weights) == sorted(set(report["uniform"]) - set(expected))
        specials.append([(z, prices.setdefault(w, len(prices))) for z, w in sorted(weights.items())])
    return prices, specials


def local_certificates(stem, targets, rank=4):
    """Generate profiles only for cuts outside the existing rank-four bank."""
    ids = cut_ids()
    used = {int(c) for s in targets for c in signed.local(s)[2]}
    chart = fixed.space(5, 62, ()) if stem == "Chart5_62" else None
    if chart is not None:
        assert used <= chart.keys()
        used = set(chart)
    new = sorted(used - ids.keys())
    imports = {"Levine.RankFourSigned.Bank", "Levine.RankFourSigned.Prices",
               "Levine.FixedSpaceRoutes", "Levine.SignedStarPairs", "Levine.Quotient.CensusBoolean"}
    bank = "RankFourSigned.bank"
    sources = {}
    links = diagram_links() if rank == 5 else {}
    prices, specials = individual(targets, links)
    price_bank = "RankFourSigned.prices"
    if prices:
        body = "open LowSigned\n\n"
        for weights, i in prices.items():
            edges = tuple(map(int, np.array(weights, dtype=np.int64) @ signed.M))
            assert sum(edges) <= 16000000 and min(weights) >= 0
            mask = hex(fixed.pack(weights, 32))
            matrix = hex(fixed.pack(edges, 32))
            body += f"private def price{i} : MatrixProfile :=\n  ⟨⟨{mask}, {matrix}⟩, by kernel_check_true⟩\n\n"
        body += "private def prices : Array MatrixProfile := #[" + ", ".join(
            f"price{i}" for i in range(len(prices))) + "]\n\n"
        body += "def orientationCost (i : Nat) := prices[i]?.getD price0\n"
        sources[stem+'Prices'] = source(["Levine.LowSignedMatrixProfile",
                                         "Levine.Quotient.CensusBoolean"], stem, body)
        imports.add("Levine.FixedSpaces." + stem + "Prices")
        price_bank = "orientationCost"
    if new:
        def planes(array):
            return "[" + ", ".join(hex(fixed.pack(map(int, (array >> b) & 1), 1))
                                   for b in range(int(max(array)).bit_length())) + "]"
        body = "open LowSigned.FastSheets\n\n"
        for i, c in enumerate(new):
            ids[c] = 8192+i
            lo, hi, spread = map(planes, signed.width(c))
            body += f"private def c{c} : Bracket :=\n  ⟨{c}, {lo}, {hi}, {spread}, by kernel_check_true⟩\n\n"
        body += "private def extra : Array Bracket := #[" + ", ".join(f"c{c}" for c in new) + "]\n"
        body += """
def bank (i : Nat) : LowSigned.Profile :=
  if i < 8192 then RankFourSigned.bank i else
    (extra[i-8192]?.map (fun b => b.original.profile)).getD (RankFourSigned.bank 0)
"""
        sources[stem+'Profiles'] = source(["Levine.RankFourSigned.Bank", "Levine.RankThreeFastBracket",
                                           "Levine.Quotient.CensusBoolean"], stem, body)
        imports.add("Levine.FixedSpaces." + stem + "Profiles")
        bank = "bank"
    compact = bool(targets) and stem not in {"Chart4_2112", "Chart4_307"}
    if compact:
        from fixed_flat import build
        imports.add("Levine.SignedStarFlat")
        # A marked sign is checked as either an individual price or an
        # exact terminal, and the uniform comparison covers all other signs.
        exceptions = [ws + sorted(links.get(s, {}).items())
                      for s, ws in zip(targets, specials, strict=True)]
        text, reads, masks = build(targets, ids, exceptions, bank, chart=chart)
        sources[stem+"Flat"] = source(imports, stem, text)
        imports = {"Levine.FixedSpaces." + stem + "Flat"}
        bank = f"(flatBook.profile {bank})"
    files = []
    for start in range(0, len(targets), 16):
        body = "open SignedStarTerminal\n\n"
        for j, stars in enumerate(targets[start:start+16], start):
            a, b, cuts, _ = signed.local(stars)
            aa, bb = hex(fixed.pack(map(int, a), 4)), hex(fixed.pack(map(int, b), 4))
            read = reads[j] if compact else [ids[int(c)] for c in cuts]
            terminals = sorted(links.get(stars, {}).items())
            checker = f"Data.flat flatValid {hex(masks[j])}" if compact else "Data.checked"
            body += f"""private def row{j} : Data :=
  ⟨⟨{j}, {list(stars)}, ⟨{len(stars)-1}, {aa}, {bb}⟩,
    {tag_array(read, rank == 5)}, {specials[j]}, {[z for z, _ in terminals]}⟩, {terminals}⟩

def dest{j} : Destination :=
  destination (⟨row{j}, {checker} (by kernel_check_true)⟩ : Certificate {bank} {price_bank})

"""
        file = stem + f"Local{start//16:03}"
        sources[file] = source(imports, stem, body)
        files.append("Levine.FixedSpaces." + file)
    return sources, files


def generate(r, k, duals, groups=None):
    if r not in (4, 5):
        raise ValueError("expected a rank-four or rank-five chart")
    stem = f"Chart{r}_{k}"
    separated = {}
    if (r, k) in fixed.WIDE_SIMPLE:
        import fixed_wide
        separated = {fixed.module(r, k, d): fixed_wide.separation(fixed.space(r, k, d))
                     for d in duals}
    if groups is None:
        search = (lambda a: fixed_wide.search(a, fixed.REPLAY)) if separated else fixed.search
        groups = [(fixed.module(r,k,d), search(fixed.space(r,k,d))[2]) for d in duals]
    targets, links = canonical(r, k, [s for _, layouts in groups for s in layouts])
    sources, files = local_certificates(stem, targets, r)
    published = sorted({-1-q for q, _, _ in links.values() if q < 0})
    extra, reps = certificate_sources(published)
    slots = {(-1-q): len(targets)+i for i,q in enumerate(published)}
    names = ([f"dest{j}" for j in range(len(targets))] +
             [f"destination RankFourSigned.terminal{reps[q]}" for q in published])
    if not names:
        raise ValueError("empty terminal list, use the empty search proof")
    body = "private def destinations : Array Destination := #[\n  " + ",\n  ".join(names) + "]\n\n"
    body += "def select (i : Nat) := destinations[i]?.getD (" + names[0] + ")\n"
    sources[stem+'Index'] = source(set(files) | extra | {"Levine.FixedSpaceRoutes"}, stem, body)
    for name, layouts in groups:
        if not layouts:
            raise ValueError("empty terminal list, use the empty search proof")
        routes = []
        for s in layouts:
            q, turns, names = links[tuple(s)]
            routes.append(f"⟨{slots.get(q,q)}, {turns}, {hex(names)}⟩")
        body = ("open GraphCutSpan.Kernel ChartWalshPrice.Adaptive.Pivot\n\n"
                "private def routes : Array Route := #[\n  " + ",\n  ".join(routes) + "]\n\n"
                "private def route (i : Nat) := routes[i]?.getD default\n\n"
                f"private def check := test rows route {stem}.select\n\n")
        parts = []
        for i in range(0, len(layouts), 16):
            parts.append(f"block{i}")
            stop = min(i+16, len(layouts))
            body += f"""private theorem block{i} : Segment check {i} {stop} :=
  @segment _ {i} {stop-i} (by kernel_check_true)

"""
        theorem = "safe"
        if name in separated:
            keep, tests = separated[name]
            theorem = f"safeSimple {keep} {tests} (by kernel_check_true)"
        body += f"""theorem safe : Spaces.Safe {r} {k} (GraphCutSpan.Fixed.gate target) :=
  FixedSpaces.{theorem} (by decide) table tags valid leaf run rows locate exact_row
    route {stem}.select {fixed.REPLAY['combined'](parts)}
"""
        sources[name+"Routes"] = source(["Levine.FixedSpaces." + name + "Valid",
                                          "Levine.FixedSpaces." + stem + "Index"], name, body)
    return sources


def orbits(r, k, duals):
    """Find a short symmetry to an earlier representative when possible."""
    address = fixed.space(r, k, ())
    words = list(address)
    group = stabilizer(r, k)
    moved = move(words, group)
    by_set, reps, links = {}, [], {}
    for dual in duals:
        positions = list(fixed.space(r, k, dual).values())
        for g, row in zip(group, moved, strict=True):
            key = frozenset(map(int, row[positions]))
            if key in by_set:
                hint = fixed.pack([address[w] for w in row], r+4)
                links[dual] = by_set[key], hint, rot[g]
                break
        else:
            reps.append(dual)
            by_set[frozenset(words[i] for i in positions)] = dual
    return reps, links


def all_sources(r, k, duals):
    files = {}
    if (r, k) == (5, 62) and () in duals:
        import fixed_core
        shared, duals = fixed_core.classify(k, duals)
        if not duals:
            return {"Chart5_62Relabel": fixed_core.module(k, shared)}
        files["Chart5_62Core"] = fixed_core.module(k, shared)
    if (r, k) == (4, 307):
        # Preserve the two independent search certificates for this chart.
        reps, links = duals, {}
    else:
        reps, links = orbits(r, k, duals)
    groups = []
    for dual in reps:
        name, body, rows = fixed.generate(r, k, dual)
        groups.append((name, rows))
        files[name] = body
        files[name + "Valid"] = fixed.validation(r, k, dual)
    files.update(generate(r, k, reps, groups))
    if (r, k) == (4, 307):
        return files

    stem = f"Chart{r}_{k}Relabel"
    imports = {"Levine.ChartWalshRelabel", "Levine.Quotient.CensusBoolean"}
    imports.update("Levine.FixedSpaces." + fixed.module(r, k, d) + "Routes" for d in reps)
    if "Chart5_62Core" in files:
        imports.add("Levine.FixedSpaces.Chart5_62Core")
    field = fixed.pack(fixed.space(r, k, ()), 15)
    text = source(imports, stem, f"""def table : Nat := {hex(field)}

theorem valid : GraphCutSpan.Fixed.correct {r} {k} table = true :=
  by kernel_check_true
""")
    for dual, (dst, hint, turns) in links.items():
        name = fixed.module(r, k, dual)
        other = fixed.module(r, k, dst)
        mask = sum(1 << a for a in fixed.space(r, k, dual).values())
        text += f"""
namespace Levine.FixedSpaces.{name}
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def target : Nat := {hex(mask)}

theorem safe : ChartWalshPrice.Adaptive.Pivot.Spaces.Safe {r} {k} (GraphCutSpan.Fixed.gate target) :=
  GraphCutSpan.Fixed.relabel (hint:={hex(hint)}) (w:={turns})
    {stem}.valid (by kernel_check_true) {other}.safe

end Levine.FixedSpaces.{name}
"""
    files[stem] = text
    return files


def grouped(files, r, k):
    """Combine the row, validity and route proofs under one import header."""
    if (r, k) == (4, 307):
        raise ValueError("chart 307 imports individual route proofs")
    result = files.copy()
    last = f"Chart{r}_{k}Relabel"
    prefix = f"Row{r}_{k}_"
    rows = sorted(n for n in result if n == prefix or (n.startswith(prefix) and n[-1].isdigit()))
    if not rows:
        if (r, k) == (5, 62) and set(result) == {last}:
            return result
        raise ValueError("no row proofs to combine")
    keys = [name + ext for name in rows for ext in ("", "Valid", "Routes")]
    if last in result:
        keys.append(last)
    imports, local, bodies = set(), set(), []
    for name in keys:
        head, body = result.pop(name).split("\n\n", 1)
        for line in head.splitlines():
            if line not in local:
                imports.add(line)
        local.add(f"import Levine.FixedSpaces.{name}")
        bodies.append(body.rstrip())
    result[last] = "\n".join(sorted(imports)) + "\n\n" + "\n\n".join(bodies) + "\n"
    return result


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart", type=int)
    parser.add_argument("duals", nargs="*", help="normal[,normal...] (omit to use the fixed chart list)")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--grouped", action="store_true",
                        help="combine the row proofs in one module")
    parser.add_argument("--out", type=Path, default=fixed.OUT)
    args = parser.parse_args()
    duals = [tuple(map(int, x.split(","))) if x else () for x in args.duals] or fixed.FIXED[4, args.chart]
    files = all_sources(4, args.chart, duals)
    if args.grouped:
        files = grouped(files, 4, args.chart)
    for name, body in files.items():
        path = args.out / (name + ".lean")
        if args.write:
            args.out.mkdir(exist_ok=True, parents=True)
            path.write_text(body)
        elif path.read_text() != body:
            raise SystemExit(f"Mismatch at {path}")
        print(name)
