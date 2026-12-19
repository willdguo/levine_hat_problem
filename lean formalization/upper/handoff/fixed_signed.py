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
    published = {tuple(sorted(s)): (i, s) for i, (_, s) in signed.records('sources',1193,1466)}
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


def local_certificates(stem, targets):
    """Generate profiles only for cuts outside the existing rank-four bank."""
    ids = cut_ids()
    used = {int(c) for s in targets for c in signed.local(s)[2]}
    new = sorted(used - ids.keys())
    imports = {"Levine.RankFourSigned.Bank", "Levine.RankFourSigned.Prices",
               "Levine.FixedSpaceRoutes", "Levine.SignedStarPairs", "Levine.Quotient.CensusBoolean"}
    bank = "RankFourSigned.bank"
    sources = {}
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
    files = []
    for start in range(0, len(targets), 16):
        body = "open SignedStarTerminal\n\n"
        for j, stars in enumerate(targets[start:start+16], start):
            a, b, cuts, _ = signed.local(stars)
            aa, bb = hex(fixed.pack(map(int, a), 4)), hex(fixed.pack(map(int, b), 4))
            read = [ids[int(c)] for c in cuts]
            body += f"""private def row{j} : Data :=
  ⟨⟨{j}, {list(stars)}, ⟨{len(stars)-1}, {aa}, {bb}⟩,
    #{read}, [], []⟩, []⟩

def dest{j} : Destination :=
  destination (⟨row{j}, Data.checked (by kernel_check_true)⟩ : Certificate {bank} RankFourSigned.prices)

"""
        file = stem + f"Local{start//16:03}"
        sources[file] = source(imports, stem, body)
        files.append("Levine.FixedSpaces." + file)
    return sources, files


def generate(r, k, duals):
    if r != 4:
        raise ValueError("expected a rank-four chart")
    stem = f"Chart{r}_{k}"
    groups = [(fixed.module(r,k,d), fixed.search(fixed.space(r,k,d))[2]) for d in duals]
    targets, links = canonical(r, k, [s for _, layouts in groups for s in layouts])
    for stars in targets:
        paid = signed.analyze(stars, {})
        if paid["uniform"]:
            raise ValueError(f"needs individual orientation checks for {stars}")
    sources, files = local_certificates(stem, targets)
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
        body += f"""theorem safe : Spaces.Safe {r} {k} (GraphCutSpan.Fixed.gate target) :=
  FixedSpaces.safe (by decide) table tags valid leaf run rows locate exact_row
    route {stem}.select {fixed.REPLAY['combined'](parts)}
"""
        sources[name+"Routes"] = source(["Levine.FixedSpaces." + name + "Valid",
                                          "Levine.FixedSpaces." + stem + "Index"], name, body)
    return sources


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart", type=int)
    parser.add_argument("duals", nargs="+", help="normal[,normal...]")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--out", type=Path, default=fixed.OUT)
    args = parser.parse_args()
    duals = [tuple(map(int, x.split(","))) for x in args.duals]
    for name, body in generate(4, args.chart, duals).items():
        path = args.out / (name + ".lean")
        if args.write:
            args.out.mkdir(exist_ok=True, parents=True)
            path.write_text(body)
        elif path.read_text() != body:
            raise SystemExit(f"Mismatch at {path}")
        print(name)
