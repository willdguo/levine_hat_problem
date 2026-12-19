"""Group rank-four signed layouts by a graph with selected bridges removed.

The generator proposes where to put the core hats and a fresh pivot for
each removed edge. SignedStarBridge independently checks the triangular
change of bits and the envelope for all bridge signs and orientations.
Any ungrouped layout still uses the ordinary fixed_signed checker.
"""

from argparse import ArgumentParser
from collections import defaultdict
from itertools import combinations
import json
from pathlib import Path

import numpy as np

import fixed_signed as fs
from fixed_signed import fixed, signed


def roots(stars, bridges):
    """Use every core hat, then one fresh hat per bridge and any spare roots."""
    kept = 32767 ^ sum(bridges)
    idx = sorted((i for i, w in enumerate(stars) if w & kept), key=lambda i: stars[i] & kept)
    active = set(idx)
    pairs = {b: [i for i, w in enumerate(stars) if w & b] for b in bridges}
    chosen = {}
    while pairs:
        for b, (i, j) in pairs.items():
            if i in active and j in active:
                return None
            if i in active or j in active:
                break
        else:
            b, (i, j) = next(iter(pairs.items()))
            active.add(i)
        if j in active:
            i, j = j, i
        chosen[b] = (i, j)
        active.add(j)
        del pairs[b]
    order = idx + [chosen[b][1] for b in bridges]
    order += sorted(active - set(order))
    assert len(order) == len(stars)
    parents = [0] * len(idx) + [order.index(chosen[b][0]) for b in bridges]
    return tuple(stars[i] for i in order), fixed.pack(parents, 4)


def template(core, bridges):
    return (core[0] | sum(bridges), *core[1:], *bridges)


def safe(core, bridges):
    """Bound all sign choices independently on each underlying cut."""
    _, _, cuts, neg = signed.local(template(core, bridges))
    half = len(cuts) // 2
    rows = np.array([signed.width(int(c))[2] for c in cuts[:half]])
    for b in bridges:
        rows = np.maximum(rows, rows[:, np.arange(1024) ^ signed.Z[b]])
    offsets = np.arange(1024)[None, :] ^ signed.Z[neg[:half], None]
    scores = rows[np.arange(half)[:, None], offsets].sum(axis=0)
    return scores.max() <= 6 * half


def plan(layouts, minimum=3):
    """Prefer removing more edges, then cover large groups first."""
    by_mask = defaultdict(list)
    for i, stars in enumerate(layouts):
        cuts = set(map(int, signed.local(stars)[2]))
        available = tuple(1 << e for e in range(15) if 1 << e in cuts)
        by_mask[available].append(i)
    chosen = []
    remaining = set(range(len(layouts)))
    for size in [3, 2, 1]:
        groups = defaultdict(dict)
        for available, indices in by_mask.items():
            for bridges in combinations(available, size):
                keep = 32767 ^ sum(bridges)
                for i in indices:
                    if i not in remaining:
                        continue
                    stars = layouts[i]
                    key = tuple(sorted(s & keep for s in stars if s & keep))
                    labels = roots(stars, bridges)
                    if labels is not None:
                        groups[key, bridges][i] = labels
        while groups:
            pair = max(groups, key=lambda p: len(remaining.intersection(groups[p])))
            rows = groups.pop(pair)
            hits = sorted(remaining.intersection(rows))
            if len(hits) < minimum:
                break
            if safe(*pair):
                chosen.append((pair, {i: rows[i] for i in hits}))
                remaining.difference_update(hits)
    return chosen, sorted(remaining)

def layout(stars):
    a, b = zip(*([i for i, v in enumerate(stars) if v >> j & 1] for j in range(15)))
    return f"⟨{len(stars)-1}, {hex(fixed.pack(a,4))}, {hex(fixed.pack(b,4))}⟩"


def envelope(cut, bridges):
    table = signed.width(cut)[2]
    for b in bridges:
        table = np.maximum(table, table[np.arange(1024) ^ signed.Z[b]])
    return table


def sheet_body(number, bridges, cuts, ids, bank):
    from fixed_flat import _pack, _tree

    edges = [b.bit_length()-1 for b in bridges]
    body = f"def edges{number} : List (Fin 15) := {edges}\n\n"
    headers = 0
    words = []
    for i, c in enumerate(cuts):
        cap, width, word = _pack(envelope(c, bridges))
        lanes = [hex((int(word, 16) >> (1024*j)) % (1 << 1024)) for j in range(width)]
        body += f"""private def sheet{number}_{i} : Bridge.Sheet edges{number} :=
  Bridge.widen edges{number} ({bank} {ids[c]}) [{", ".join(lanes)}] (by kernel_check_true)

"""
        headers |= (i | (c << 16) | (cap << 31) | (width << 35)) << (38*i)
        words.append(word)
    names = ", ".join(f"sheet{number}_{i}" for i in range(len(cuts)))
    body += f"""private def sheets{number} : Array (Bridge.Sheet edges{number}) := #[{names}]

def read{number} (i : Nat) := sheets{number}[i]?.getD sheet{number}_0

def ledger{number} : SignedStarTerminal.Flat.Book :=
  ⟨{len(cuts)}, {hex(headers)}, {_tree(words)}⟩

theorem valid{number} : ledger{number}.valid (fun i => (read{number} i).profile) = true :=
  by kernel_check_true

"""
    return body


def subset(cuts, signs, bridges):
    """Use the cap for every unselected word of the complementary half."""
    n = len(cuts) // 2
    rows = np.array([envelope(int(c), bridges) for c in cuts[:n]])
    maximum = rows.max(axis=1)
    deficit = int(maximum.sum()) - 6 * n
    keys = np.arange(1024)[None, :] ^ signed.Z[signs[:n], None]
    gains = maximum[:, None] - rows[np.arange(n)[:, None], keys]
    remaining = np.full(1024, deficit, dtype=np.int64)
    mask = 0
    while remaining.max() > 0:
        score = np.minimum(gains, remaining).sum(axis=1)
        i = int(score.argmax())
        if score[i] <= 0:
            raise ValueError("an envelope fails to cover its core")
        remaining = np.maximum(remaining - gains[i], 0)
        gains[i] = 0
        mask |= 1 << i
    return mask


def core_body(pair, number, bucket, ids):
    core, bridges = pair
    full = template(core, bridges)
    _, _, cuts, signs = signed.local(full)
    tags = [ids[int(c)] for c in cuts]
    mask = subset(cuts, signs, bridges)
    return f"""def bridge{number} : Bridge.Certificate :=
  Bridge.checked read{bucket} valid{bucket} {layout(full)} {list(full)}
    #{tags} {hex(mask)} (by kernel_check_true)

"""

def attachment_body(index, number, record):
    stars, parents = record
    return f"""def attached{index} : Destination :=
  Bridge.attachment bridge{number} {layout(stars)} {hex(parents)}
    {list(stars)} (by kernel_check_true)

"""

def certificates(stem, targets, minimum):
    """Assemble the local and bridge destinations in canonical order."""
    assignments, other = plan(targets, minimum)
    residual = [targets[i] for i in other]
    outputs, imports = fs.local_certificates(stem, residual)
    destinations = {i: (f"dest{j}", targets[i]) for j, i in enumerate(other)}
    if not assignments:
        return outputs, imports, destinations
    ids = fs.cut_ids()
    bank = "RankFourSigned.bank"
    base = {"Levine.SignedStarBridge", "Levine.RankFourSigned.Bank", "Levine.Quotient.CensusBoolean"}
    needed = set()
    representatives = []
    for pair, _ in assignments:
        stars = template(*pair)
        extra = set(map(int, signed.local(stars)[2])) - ids.keys()
        if extra - needed:
            needed.update(extra)
            representatives.append(stars)
    if needed:
        # Only keep the profile definitions from these representative layouts.
        name = stem + "BridgeBank"
        files, _ = fs.local_certificates(name, representatives)
        outputs[name+"Profiles"] = files[name+"Profiles"]
        ids.update((c, 8192+i) for i, c in enumerate(sorted(needed)))
        bank = name+".bank"
        base.add("Levine.FixedSpaces."+name+"Profiles")
    buckets = defaultdict(list)
    for number, (pair, _) in enumerate(assignments):
        buckets[pair[1]].append((number, pair))
    owners = {}
    for bucket, (bs, entries) in enumerate(buckets.items()):
        cuts = sorted({int(c) for _, pair in entries
                       for c in signed.local(template(*pair))[2]})
        index = {c: i for i, c in enumerate(cuts)}
        page = stem+f"Envelope{bucket:03}"
        outputs[page] = fs.source(base, stem, sheet_body(bucket, bs, cuts, ids, bank))
        for start in range(0, len(entries), 8):
            batch = entries[start:start+8]
            text = "".join(core_body(pair, j, bucket, index) for j, pair in batch)
            block = stem+f"Bridge{bucket:03}_{start//8:03}"
            outputs[block] = fs.source({"Levine.FixedSpaces."+page}, stem, text)
            for j, _ in batch:
                owners[j] = block
    attach = [(i, j, labels) for j, (_, rows) in enumerate(assignments) for i, labels in rows.items()]
    for i, _, (stars, _) in attach:
        destinations[i] = f"attached{i}", stars
    for start in range(0, len(attach), 64):
        chunk = attach[start:start+64]
        modules = {"Levine.FixedSpaces."+owners[j] for i, j, r in chunk}
        body = "".join(attachment_body(i, j, r) for i, j, r in chunk)
        file = stem+f"Attached{start//64:03}"
        outputs[file] = fs.source(modules, stem, body)
        imports.append("Levine.FixedSpaces."+file)
    return outputs, imports, destinations


def separate(k, dual):
    """Greedily find a family of cuts distinguishing every nonparallel label."""
    words = fixed.space(4, k, dual)
    colors = [0]*15
    witnesses = []
    while True:
        def gain(w):
            return len({(colors[i], (w >> i) & 1) for i in range(15)})

        best = max(words, key=gain)
        if gain(best) == len(set(colors)):
            break
        colors = [2*c + ((best >> i) & 1) for i, c in enumerate(colors)]
        witnesses.append(words[best])
    return sum(1 << colors.index(c) for c in set(colors)), witnesses


def generate(k, duals, minimum):
    """Return the ordinary fixed-space searches with a mixed destination index."""
    stem = f"Chart4_{k}"
    files, groups, separated = {}, [], {}
    for dual in duals:
        use_separation = len(dual) <= 1 or (k in (15, 161) and len(dual) == 3)
        keep, cuts = separate(k, dual) if use_separation else (None, [])
        name, body, leaves = fixed.generate(4, k, dual, keep=keep)
        if keep is not None:
            separated[name] = keep, cuts
        if not leaves:
            raise ValueError("empty fixed search, use an empty-search proof")
        files[name] = body
        files[name+"Valid"] = fixed.validation(4, k, dual)
        groups.append((name, leaves))
    targets, links = fs.canonical(4, k, [s for _, layouts in groups for s in layouts])
    local, imports, destinations = certificates(stem, targets, minimum)
    files.update(local)
    published = sorted({-1-q for q, _, _ in links.values() if q < 0})
    extra, reps = fs.certificate_sources(published)
    slots = {-1-q: len(targets)+i for i, q in enumerate(published)}
    names = ([destinations[i][0] for i in range(len(targets))] +
             [f"destination RankFourSigned.terminal{reps[q]}" for q in published])
    body = "private def destinations : Array Destination := #[\n  " + ",\n  ".join(names) + "]\n\n"
    body += "def select (i : Nat) := destinations[i]?.getD (" + names[0] + ")\n"
    files[stem+"Index"] = fs.source(set(imports) | extra | {"Levine.FixedSpaceRoutes"}, stem, body)
    for name, layouts in groups:
        routes = []
        for stars in layouts:
            q, turns, packed = links[tuple(stars)]
            if q >= 0 and destinations[q][1] != targets[q]:
                # The old packed list maps each canonical hat to a physical hat.
                # Reorder it so the new pivot hats occur immediately after the core.
                perm = fs.locations(targets[q], destinations[q][1])
                reordered = [(packed >> (4*((perm >> (4*i)) & 15))) & 15
                             for i in range(len(targets[q]))]
                packed = fixed.pack(reordered, 4)
            routes.append(f"⟨{slots.get(q,q)}, {turns}, {hex(packed)}⟩")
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
            keep, cuts = separated[name]
            theorem = f"safeSimple {keep} {cuts} (by kernel_check_true)"
        body += f"""theorem safe : Spaces.Safe 4 {k} (GraphCutSpan.Fixed.gate target) :=
  FixedSpaces.{theorem} (by decide) table tags valid leaf run rows locate exact_row
    route {stem}.select {fixed.REPLAY['combined'](parts)}
"""
        files[name+"Routes"] = fs.source(["Levine.FixedSpaces." + name + "Valid",
                                         "Levine.FixedSpaces." + stem + "Index"], name, body)
    return files


def combine(files, k):
    """Merge short pages to amortize importing their common Lean dependencies."""
    import re
    result = files.copy()
    stem = f"Chart4_{k}"
    shared = stem + "Profiles"
    extra = stem + "BridgeBankProfiles"
    redundant = (extra in files and shared in files and
                 files[extra].replace(stem+"BridgeBank", stem) == files[shared])
    if redundant:
        result.pop(extra)
    replacements = {}
    for typ, pattern, count in [
        ("Prices", r"(?:Profiles|Prices)", 2),
        ("Bridge", r"Bridge\d+_\d+", 3),
        ("Attached", r"Attached\d+", 4),
        ("Local", r"Local\d+", 3),
    ]:
        pending = sorted(n for n in result if re.fullmatch(stem+pattern, n))
        for j in range(0, len(pending), count):
            members = pending[j:j+count]
            if len(members) == 1:
                continue
            name = stem+f"{typ}Group{j//count:03}"
            imports, bodies = set(), []
            for member in members:
                head, body = result.pop(member).split("\n\n", 1)
                imports.update(head.splitlines())
                bodies.append(body.rstrip())
                replacements[member] = name
            result[name] = "\n".join(sorted(imports))+"\n\n"+"\n\n".join(bodies)+"\n"
    for name, text in result.items():
        if redundant:
            text = text.replace(stem+"BridgeBank", stem)
        head, body = text.split("\n\n", 1)
        imports = set()
        for line in head.splitlines():
            start = "import Levine.FixedSpaces."
            old = line.removeprefix(start)
            imports.add(start+replacements[old] if old in replacements else line)
        result[name] = "\n".join(sorted(imports))+"\n\n"+body
    return result


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart", type=int)
    parser.add_argument("duals", type=Path, nargs="?", help="optional JSON array of dual normal lists")
    parser.add_argument("--minimum", type=int, default=3)
    parser.add_argument("--combine", action="store_true", help="merge short certificate modules")
    parser.add_argument("--grouped", action="store_true", help="combine the fixed searches under one import")
    parser.add_argument("--check", action="store_true", help="compare against the checked-in sources")
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    selected = ([tuple(xs) for xs in json.loads(args.duals.read_text())]
                if args.duals else fixed.FIXED[4, args.chart])
    result = generate(args.chart, selected, args.minimum)
    if args.grouped:
        result = fs.grouped(result, 4, args.chart)
    if args.combine:
        result = combine(result, args.chart)
    if args.check:
        folder = args.out or fixed.OUT
        for name, source in result.items():
            if (folder / (name + ".lean")).read_text() != source:
                raise SystemExit(f"Mismatch at {name}")
    elif args.out:
        args.out.mkdir(exist_ok=True, parents=True)
        for name, source in result.items():
            (args.out / (name + ".lean")).write_text(source)
    print(f"{len(result)} modules, {sum(map(len,result.values()))} characters")
