"""Generate the arithmetic part of a search at one fixed physical cut space.

Lean checks the buckets, the span restriction and the lookup at every leaf.
The stored layouts are proposed inputs to the separate signed check.
"""

from argparse import ArgumentParser
from itertools import combinations
from pathlib import Path
import runpy

import middle_rows as m

HERE = Path(__file__).resolve().parent
REPLAY = runpy.run_path(str(HERE / "graph_replay" / "levine-emit-low-proofs.py"))
OUT = HERE.parent / "Levine" / "FixedSpaces"


def space(r, k, dual):
    words = [m.section(w) ^ c for w in m.span(m.entries(r)[k]) for c in m.SIMPLEX]
    return {w: a for a, w in enumerate(words)
            if all((a & u).bit_count() % 2 == 0 for u in dual)}


def search(address):
    """A proposal may be incomplete. Lean's independent traversal checks it."""
    buckets = [[] for _ in range(15)]
    for w, a in address.items():
        if w:
            buckets[(w & -w).bit_length() - 1].append((w, a))
    allowed = REPLAY["closed_masks"](buckets)
    layouts = []

    def visit(once, done, last, lower, span, stars):
        if done == 32767:
            if len(span) == len(address):
                layouts.append(stars)
            return
        e = ((done + 1) & ~done).bit_length() - 1
        for w, a in buckets[e]:
            if w & done or (last == e and w < lower):
                continue
            closed = done | (once & w)
            if (allowed >> closed) & 1:
                child = span if a in span else span | {z ^ a for z in span}
                visit(once ^ w, closed, e, w, child, [w] + stars)

    visit(0, 0, 15, 0, {0}, [])
    return buckets, allowed, layouts


def pack(values, width):
    return sum(x << (width * i) for i, x in enumerate(values))


def layout_index(rows):
    """The index is only a hint. The test compares the full ordered list."""
    keys = [len(xs) + 16 * pack(xs, 15) for xs in rows]
    assert len(set(keys)) == len(keys)
    bins = len(keys) // 3 + 1
    for size in range(2 * len(keys) + 1, 4 * len(keys) + 10, 2):
        proposal = try_index(keys, bins, size)
        if proposal is not None:
            return proposal
    raise ValueError("No lookup table found")


def try_index(keys, bins, size):
    groups, slots, seeds = [[] for _ in range(bins)], {}, [0] * bins
    for i, key in enumerate(keys):
        groups[key % 2305843009213693951 % bins].append((i, key))
    for j, items in sorted(enumerate(groups), key=lambda p: -len(p[1])):
        for seed in range(min(65536, size)):
            loc = [(key % 2305843009213693921 + seed * (1 + key % 2305843009213693907
                    % (size - 1))) % size for _, key in items]
            if len(set(loc)) == len(loc) and not slots.keys() & set(loc):
                seeds[j] = seed
                slots.update((pos, i) for pos, (i, _) in zip(loc, items, strict=True))
                break
        else:
            return None
    ids = pack((slots.get(j, 0) for j in range(size)), 16)
    return f"⟨{bins}, {size}, {hex(pack(seeds, 16))}, {hex(ids)}⟩"


def lookup(address, width):
    """Choose coordinate bits that separate all allowed vertex stars."""
    for cols in combinations(range(15), len(address).bit_length() - 1):
        pos = {sum(((w >> e) & 1) << j for j, e in enumerate(cols)): a
               for w, a in address.items()}
        if len(pos) == len(address):
            values = hex(pack((pos[i] for i in range(len(pos))), width))
            key = " + ".join(f"(((w >>> {e}) % 2) <<< {j})" for j, e in enumerate(cols)) or "0"
            return f"⟨({values} >>> ({width} * ({key}))) % {1 << width}, Nat.mod_lt _ (by decide)⟩"
    raise ValueError("Chart addresses are not injective")


def module(r, k, dual):
    return f"Row{r}_{k}_" + "_".join(map(str, dual))


def split_ranges(slots, allowed, keep, first):
    """Estimate the search cost below each surviving four-star prefix."""
    def visit(once, done, last, lower, stars):
        if done == 32767:
            result = 1
        else:
            e = ((done + 1) & ~done).bit_length() - 1
            result = 1
            for w, _ in slots[e]:
                if w & done or (last == e and w < lower):
                    continue
                closed = done | (once & w)
                if not (allowed >> closed) & 1:
                    continue
                if any((keep & w & x).bit_count() > 1 for x in stars):
                    continue
                result += visit(once ^ w, closed, e, w, [w] + stars)
        if len(stars) == 4 or (done == 32767 and len(stars) < 4):
            costs.append(result)
        return result

    costs = []
    if visit(first, 0, 0, first, [first]) < 600:
        return []
    ranges, start, total = [], 0, 0
    for i, cost in enumerate(costs):
        if i > start and total + cost > 500:
            ranges.append((start, i))
            start, total = i, 0
        total += cost
    return ranges + [(start, len(costs))]


def generate(r, k, dual, *, keep=None):
    name = module(r, k, dual)
    address = space(r, k, dual)
    mask = sum(1 << a for a in address.values())
    slots, flats, layouts = search(address)
    assert 3 <= r <= 4 and len(layouts) < 65536
    buckets = ",\n  ".join(str(row) for row in slots)
    data = ",\n  ".join(str(row) for row in layouts)
    leaf = f"""private def index : LayoutIndex := {layout_index(layouts)}

def rows : Array (List Nat) := #[
  {data}]

def record (i : Nat) := rows[i]?.getD []

def leaf (s : List Nat) := record (index.find s) == s

def locate (s : List Nat) := index.find s

theorem exact_row (s : List Nat) (pass : leaf s = true) : record (locate s) = s :=
  beq_iff_eq.mp pass
""" if layouts else "def leaf (_ : List Nat) := false\n"
    parts = []
    proofs = []
    count = len(slots[0])
    if keep is None:
        span = "GraphSpanTarget"
        width = 4
        slot = "table.targetSlot allowed terminal"
        terminal = f"private def terminal := Table.onSpan {r} target leaf"
        final = "leaf"
        run = "target_segment (by decide) allowed possible terminal"
    else:
        span = "GraphSpanSimpleSplit"
        width = 1
        slot = f"table.simpleSlot {keep} allowed target leaf"
        terminal = "-- The selected edge labels are separated by cuts in this space."
        final = f"(Table.guarded {keep} leaf)"
        run = f"simple_segment (by decide) allowed possible {keep} target leaf"
    for j in range(0, count, width):
        parts.append(f"part{j}")
        ranges = split_ranges(slots, flats, keep, slots[0][j][0]) if keep is not None else []
        if ranges:
            segments = []
            prefix_slot = f"table.prefixSlot {keep} allowed target leaf 3 {j}"
            for a, b in ranges:
                segments.append(f"piece{j}_{a}")
                proofs.append(f"""private theorem piece{j}_{a} : Segment ({prefix_slot}) {a} {b} :=
  @segment _ {a} {b-a} (by kernel_check_true)""")
            proofs.append(f"""private theorem part{j} : Segment ({slot}) {j} {j+1} :=
  table.simple_of_prefixes {keep} allowed target leaf 3 {j} {ranges[-1][1]}
    (by kernel_check_true) {REPLAY['combined'](segments)}""")
            continue
        proofs.append(f"""private theorem part{j} : Segment ({slot}) {j} {min(j+width,count)} :=
  @segment _ {j} {min(width,count-j)} (by kernel_check_true)""")
    assert count > 0
    checks = "\n".join(proofs)
    body = f"""import Levine.{span}
import Levine.Quotient.CensusBoolean

namespace Levine.FixedSpaces.{name}
open GraphCutSpan GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def target : Nat := {hex(mask)}

private def buckets : Array (List (Nat × Fin {1 << (r+4)})) := #[
  {buckets}]

def table : Table {r} where
  bucket := fun e => buckets[e]?.getD []
  chart := {{
    family := fun e => (buckets[e]?.getD []).map Prod.fst
    tag := fun w => {lookup(address, r+4)}
    full := none
    peaks := ⟨0, 0, 0, 0⟩
    marks := [] }}

{leaf}
{terminal}

theorem tags : table.agrees = true := by kernel_check_true

private def allowed : Nat := {hex(flats)}
private theorem possible : (table.flats == allowed) = true := by kernel_check_true

{checks}

theorem run : table.run (Table.onSpan {r} target {final}) = true :=
  table.run_of_{run} (n := {count})
    (by decide) (by kernel_check_true) {REPLAY['combined'](parts)}

end Levine.FixedSpaces.{name}
"""
    return name, body, layouts


FIXED = {
    (4, 16): [
        (193, 34, 227, 36, 229, 6, 199, 24, 217, 58, 251, 60, 253, 30, 223),
        (241, 34, 211, 36, 213, 6, 247, 24, 233, 58, 203, 60, 205, 30, 239),
        (193, 130, 67, 36, 229, 166, 103, 56, 249, 186, 123, 28, 221, 158, 95),
        (193, 18, 211, 36, 229, 54, 247),
        (17, 82, 67, 36, 53, 118, 103),
        (193, 18, 211, 40, 233, 58, 251),
        (98, 53, 87, 41, 75, 28, 126),
        (33, 18, 51),
        (193, 50, 243),
        (17, 82, 67),
        (17, 98, 115),
        (33, 226, 195),
        (17, 40, 57),
        (18, 40, 58),
        (98, 40, 74),
        (84, 120, 44),
        (21, 217, 204),
        (17,),
        (113,),
        (18,),
        (98,),
        (35,),
        (40,),
        (56,),
        (28,),
        (),
    ],
    (4, 234): [(146, 29, 143), (18, 157, 143), (145, 30, 143), (17, 158, 143)],
    (4, 307): [(137,), (143,)],
    (4, 1028): [(5,), (7,), (9,), (11,), (12,), (14,)],
    (4, 2112): [
        (145, 98, 243, 36, 181, 70, 215, 72, 217, 42, 187, 108, 253, 14, 159),
        (241, 18, 227, 68, 181, 86, 167, 72, 185, 90, 171, 12, 253, 30, 239),
        (145, 66, 211, 116, 229, 54, 167, 72, 217, 10, 155, 60, 173, 126, 239),
    ],
    (4, 2195): [(18, 20, 6), (50, 52, 6)],
    (4, 2722): [(50, 196, 246), (50, 244, 198)],
    (4, 309): [
        (17, 34, 51, 24, 9, 58, 43),
        (33, 18, 51, 40, 9, 58, 27),
        (33, 178, 147, 40, 9, 154, 187),
        (113, 82, 35, 120, 9, 42, 91),
        (147, 165, 54, 9, 154, 172, 63),
        (114, 68, 54, 185, 203, 253, 143),
        (17, 24, 9),
        (65, 72, 9),
        (35, 9, 42),
        (18, 9, 27),
        (50, 9, 59),
        (54, 9, 63),
        (9,),
    ],
    (4, 616): [
        (113, 194, 179, 68, 53, 134, 247, 24, 105, 218, 171, 92, 45, 158, 239),
        (209, 226, 51, 100, 181, 134, 87, 24, 201, 250, 43, 124, 173, 158, 79),
        (97, 18, 115, 132, 229, 150, 247),
        (97, 132, 229),
        (67,),
        (100,),
    ],
    (4, 1055): [
        (33, 196, 229, 56, 25, 252, 221),
        (17, 12, 29),
        (33, 156, 189),
        (179, 45, 158),
        (17,),
        (156,),
    ],
    (4, 2119): [
        (113, 50, 67, 20, 101, 38, 87, 24, 105, 42, 91, 12, 125, 62, 79),
        (241, 178, 67, 20, 229, 166, 87, 24, 233, 170, 91, 12, 253, 190, 79),
        (113, 194, 179, 20, 101, 214, 167, 24, 105, 218, 171, 12, 125, 206, 191),
        (17, 130, 147, 68, 85, 198, 215, 56, 41, 186, 171, 124, 109, 254, 239),
        (50, 84, 102),
        (65,),
    ],
    (4, 2394): [
        (66, 20, 86),
    ],
    (4, 39): [
        (241, 34, 211, 36, 213, 6, 247, 24, 233, 58, 203, 60, 205, 30, 239),
        (241, 18, 227, 132, 117, 150, 103, 40, 217, 58, 203, 172, 93, 190, 79),
        (241, 130, 115, 36, 213, 166, 87, 56, 201, 186, 75, 28, 237, 158, 111),
        (241, 162, 83, 36, 213, 134, 119, 56, 201, 154, 107, 28, 237, 190, 79),
        (17, 130, 147, 36, 53, 166, 183, 72, 89, 202, 219, 108, 125, 238, 255),
        (33, 18, 51, 88, 121, 74, 107),
        (33, 52, 21, 216, 249, 236, 205),
        (18, 20, 6, 56, 42, 44, 62),
        (162, 36, 134, 56, 154, 28, 190),
        (98, 53, 87, 41, 75, 28, 126),
        (18, 229, 247, 41, 59, 204, 222),
        (51, 53, 6, 24, 43, 45, 30),
        (211, 229, 54, 40, 251, 205, 30),
        (33, 18, 51),
        (36, 56, 28),
        (84, 120, 44),
        (53, 41, 28),
        (21, 217, 204),
        (54, 250, 204),
        (33, 28, 61),
        (17, 204, 221),
        (17,),
        (54,),
        (40,),
        (28,),
        (204,),
        (),
    ],
    (4, 144): [
        (211, 229, 54, 152, 75, 125, 174),
        (211, 152, 75),
        (54, 75, 125),
        (198, 88, 158),
        (213, 75, 158),
        (198,),
        (75,),
    ],
    (4, 194): [
        (6,),
    ],
    (4, 1030): [
        (84, 88, 12),
        (54, 58, 12),
        (54, 56, 14),
        (84, 90, 14),
        (12,),
        (14,),
    ],
    (4, 1050): [
        (163, 116, 215, 89, 250, 45, 142),
        (17, 230, 247, 136, 153, 110, 127),
        (150, 24, 142),
        (198, 72, 142),
        (214, 88, 142),
        (151, 25, 142),
        (215, 89, 142),
        (17, 142, 159),
        (142,),
    ],
    (4, 2089): [
        (145, 226, 115, 68, 213, 166, 55, 40, 185, 202, 91, 108, 253, 142, 31),
    ],
    (4, 2090): [
        (81, 130, 211, 52, 101, 182, 231, 152, 201, 26, 75, 172, 253, 46, 127),
    ],
    (4, 5742): [(17,), (97,), (129,), (18,), (34,), (194,), (3,), (67,), (163,), (20,),
                (36,), (196,), (5,), (69,), (165,), (23,), (103,), (135,), (40,), (88,),
                (136,), (9,), (57,), (73,), (10,), (74,), (154,), (27,), (43,), (139,),
                (12,), (76,), (156,), (29,), (45,), (141,), (46,), (94,), (142,), (15,),
                (63,), (79,), ()],
}


def branch_guard(r, k, body, duals, other, exceptions):
    """One low bit selects a graph search, the next bits select its mask."""
    levels = []
    for i, dual in enumerate(duals):
        name = f"FixedSpaces.{module(r,k,dual)}"
        levels.append((f"(GraphCutSpan.Fixed.gate {name}.target)", name + ".safe", {dual: 0}))
    j = 0
    while len(levels) > 1:
        combined = []
        for i in range(0, len(levels)-1, 2):
            left, a, xs = levels[i]
            right, b, ys = levels[i+1]
            label = f"fixed{j}"
            body += f"""private def {label} := Pivot.Spaces.alternate {left} {right}

private theorem {label}_ok : Pivot.Spaces.Safe {r} {k} {label} :=
  Pivot.Spaces.Safe.alternate {a} {b}

"""
            pointers = {d:2*v for d,v in xs.items()} | {d:2*v+1 for d,v in ys.items()}
            combined.append((label, label+"_ok", pointers))
            j += 1
        if len(levels) % 2:
            combined.append(levels[-1])
        levels = combined

    right, checked, pointers = levels[0]
    exceptions.update({d:2*v for d,v in other.items()})
    exceptions.update({d:2*v+1 for d,v in pointers.items()})
    return body + f"""private def guard := Pivot.Spaces.alternate Remainder.guard {right}

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  Pivot.Spaces.Safe.alternate Remainder.guard_ok {checked}

"""


def guard(r, k, words, exceptions, **options):
    """Combine the existing signed checker with a checked graph search."""
    import section_batch
    duals = FIXED[r, k]
    other = {d: value for d, value in exceptions.items() if d not in duals}
    assert set(duals) == set(exceptions) - set(other)
    # The whole cut space is accessed through a 24-bit tree address.
    # Lay out its proof first, before assigning the 32-bit table entries.
    if () in other and len(duals) > 4:
        other = {(): other[()]} | other
    original = section_batch.signed_cases(r, k, words, other, **options)
    body = "namespace Remainder\n\n" + original + "end Remainder\n\n"
    if len(duals) > 4 and (r, k) != (4, 1028):
        return branch_guard(r, k, body, duals, other, exceptions)
    checked, proof = "Remainder.guard", "Remainder.guard_ok"
    for i, dual in enumerate(duals):
        name = f"FixedSpaces.{module(r, k, dual)}"
        other = {d: 2 * a for d, a in other.items()}
        other[dual] = 1
        branch = "guard" if i+1 == len(duals) else f"step{i}"
        body += f"""private def {branch} := Pivot.Spaces.alternate {checked} (GraphCutSpan.Fixed.gate {name}.target)

private theorem {branch}_ok : Pivot.Spaces.Safe {r} {k} {branch} :=
  Pivot.Spaces.Safe.alternate {proof} {name}.safe

"""
        checked, proof = branch, branch + "_ok"
    exceptions.update(other)
    return body


def validation(r, k, dual):
    name = module(r, k, dual)
    return f"""import Levine.ChartWalshFixed
import Levine.FixedSpaces.{name}

namespace Levine.FixedSpaces.{name}
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem valid : GraphCutSpan.Fixed.valid table.chart {k} target = true := by
  kernel_check_true

end Levine.FixedSpaces.{name}
"""


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("spaces", nargs="+", help="rank/chart/normal[,normal...]")
    parser.add_argument("--out", type=Path, default=OUT)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    for choice in args.spaces:
        r, k, normals = choice.split("/")
        name, body, layouts = generate(int(r), int(k), tuple(map(int, normals.split(","))))
        proof = validation(int(r), int(k), tuple(map(int, normals.split(","))))
        for stem, src in [(name, body), (name + "Valid", proof)]:
            path = args.out / (stem + ".lean")
            if args.write:
                args.out.mkdir(exist_ok=True, parents=True)
                path.write_text(src)
            elif path.read_text() != src:
                raise SystemExit(f"Mismatch at {path}")
        print(name, len(layouts), "terminal layouts")
