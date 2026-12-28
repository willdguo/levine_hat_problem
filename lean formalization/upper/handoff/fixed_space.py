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


# For these charts a single two-star prefix can have thousands of descendants.
# Keep the earlier one-level split for 5/1111 so its proof replays unchanged.
WIDE_STEPS = {(5, 2), (5, 175)}
WIDE_SIMPLE = {(5, 1111)} | WIDE_STEPS


def generate(r, k, dual, *, keep=None):
    name = module(r, k, dual)
    address = space(r, k, dual)
    mask = sum(1 << a for a in address.values())
    wide = (r, k) in WIDE_SIMPLE
    if wide:
        if (r, k) in WIDE_STEPS:
            import fixed_step as fixed_wide
        else:
            import fixed_wide
        slots, flats, layouts, keep, costs = fixed_wide.search(address, REPLAY)
    else:
        slots, flats, layouts = search(address)
    assert (3 <= r <= 4 or (r == 5 and (keep is None or wide))) and len(layouts) < 65536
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
    if wide:
        span = "GraphSpanWideStep" if (r, k) in WIDE_STEPS else "GraphSpanWideSimple"
        terminal = f"-- The active cuts separate the edge labels in {keep}."
        final = f"(Table.guarded {keep} leaf)"
        run = f"wideSimple_segment allowed possible {keep} target leaf"
        parts, proofs = fixed_wide.proofs(keep, costs, REPLAY)
    elif keep is None:
        span = "GraphSpanTarget"
        width = 4
        slot = "table.targetSlot allowed terminal"
        terminal = f"private def terminal := Table.onSpan {r} target leaf"
        final = "leaf"
        run = "target_segment (by decide) allowed possible terminal"
        if r == 5:
            span = "GraphSpanWideTarget"
            slot = "table.wideTargetSlot allowed terminal"
            run = "wideTarget_segment allowed possible terminal"
    else:
        span = "GraphSpanSimpleSplit"
        width = 4 if len(dual) >= 3 else 1
        slot = f"table.simpleSlot {keep} allowed target leaf"
        terminal = "-- The selected edge labels are separated by cuts in this space."
        final = f"(Table.guarded {keep} leaf)"
        run = f"simple_segment (by decide) allowed possible {keep} target leaf"
    for j in (() if wide else range(0, count, width)):
        parts.append(f"part{j}")
        ranges = split_ranges(slots, flats, keep, slots[0][j][0]) if width == 1 else []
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
    (5, 62): [
        (65, 18, 83, 36, 101, 54, 119, 24, 89, 10, 75, 60, 125, 46, 111),
        (17, 98, 115, 132, 149, 230, 247, 24, 9, 122, 107, 156, 141, 254, 239),
        (65, 18, 83, 180, 245, 166, 231, 24, 89, 10, 75, 172, 237, 190, 255),
        (33, 18, 51, 228, 197, 246, 215, 24, 57, 10, 43, 252, 221, 238, 207),
        (209, 98, 179, 84, 133, 54, 231, 56, 233, 90, 139, 108, 189, 14, 223),
        (465, 18, 451, 36, 501, 54, 487, 24, 457, 10, 475, 60, 493, 46, 511),
        (321, 18, 339, 100, 293, 118, 311, 24, 345, 10, 331, 124, 317, 110, 303),
        (321, 18, 339, 180, 501, 166, 487, 24, 345, 10, 331, 172, 493, 190, 511),
        (449, 18, 467, 228, 293, 246, 311, 24, 473, 10, 459, 252, 317, 238, 303),
        (353, 114, 275, 52, 341, 70, 295, 56, 345, 74, 299, 12, 365, 126, 287),
        (65, 290, 355, 36, 101, 262, 327, 24, 89, 314, 379, 60, 125, 286, 351),
        (209, 386, 339, 132, 85, 262, 471, 24, 201, 410, 331, 156, 77, 286, 463),
        (65, 18, 83, 36, 101, 54, 119),
        (129, 18, 147, 36, 165, 54, 183),
        (337, 18, 323, 36, 373, 54, 359),
        (17, 146, 131, 36, 53, 182, 167),
        (17, 258, 275, 36, 53, 294, 311),
        (65, 258, 323, 36, 101, 294, 359),
        (193, 258, 451, 36, 229, 294, 487),
        (433, 258, 179, 36, 405, 294, 151),
        (449, 258, 195, 36, 485, 294, 231),
        (65, 306, 371, 36, 101, 278, 343),
        (129, 306, 435, 36, 165, 278, 407),
        (241, 306, 451, 36, 213, 278, 487),
        (65, 258, 323, 52, 117, 310, 375),
        (33, 146, 179, 84, 117, 198, 231),
        (33, 162, 131, 84, 117, 246, 215),
        (33, 258, 291, 84, 117, 342, 375),
        (161, 258, 419, 84, 245, 342, 503),
        (193, 258, 451, 84, 149, 342, 407),
        (241, 258, 499, 84, 165, 342, 423),
        (417, 258, 163, 84, 501, 342, 247),
        (449, 258, 195, 84, 405, 342, 151),
        (17, 258, 275, 132, 149, 390, 407),
        (33, 258, 291, 132, 165, 390, 423),
        (353, 258, 99, 132, 485, 390, 231),
        (17, 258, 275, 164, 181, 422, 439),
        (33, 258, 291, 180, 149, 438, 407),
        (17, 306, 291, 180, 165, 390, 407),
        (65, 306, 371, 180, 245, 390, 455),
        (65, 354, 291, 180, 245, 470, 407),
        (65, 258, 323, 212, 149, 470, 407),
        (161, 258, 419, 244, 85, 502, 343),
        (65, 54, 119, 10, 75, 60, 125),
        (177, 54, 135, 10, 187, 60, 141),
        (225, 54, 215, 10, 235, 60, 221),
        (289, 54, 279, 10, 299, 60, 285),
        (321, 54, 375, 10, 331, 60, 381),
        (337, 54, 359, 10, 347, 60, 365),
        (369, 54, 327, 10, 379, 60, 333),
        (449, 54, 503, 10, 459, 60, 509),
        (337, 70, 279, 10, 347, 76, 285),
        (401, 70, 471, 10, 411, 76, 477),
        (209, 86, 135, 10, 219, 92, 141),
        (321, 86, 279, 10, 331, 92, 285),
        (289, 102, 327, 10, 299, 108, 333),
        (289, 150, 439, 10, 299, 156, 445),
        (33, 246, 215, 10, 43, 252, 221),
        (113, 246, 135, 10, 123, 252, 141),
        (33, 278, 311, 10, 43, 284, 317),
        (289, 278, 55, 10, 299, 284, 61),
        (225, 374, 407, 10, 235, 380, 413),
        (113, 182, 199, 26, 107, 172, 221),
        (337, 182, 487, 26, 331, 172, 509),
        (481, 182, 343, 26, 507, 172, 333),
        (353, 342, 55, 26, 379, 332, 45),
        (337, 358, 55, 26, 331, 380, 45),
        (65, 86, 23, 58, 123, 108, 45),
        (65, 150, 215, 58, 123, 172, 237),
        (65, 54, 119, 90, 27, 108, 45),
        (65, 246, 183, 90, 27, 172, 237),
        (481, 246, 279, 90, 443, 172, 333),
        (129, 54, 183, 106, 235, 92, 221),
        (33, 18, 51),
        (113, 18, 99),
        (129, 18, 147),
        (241, 18, 227),
        (305, 18, 291),
        (65, 50, 115),
        (129, 50, 179),
        (129, 98, 227),
        (225, 98, 131),
        (241, 98, 147),
        (289, 98, 323),
        (33, 146, 179),
        (113, 146, 227),
        (241, 146, 99),
        (305, 146, 419),
        (33, 162, 131),
        (289, 226, 451),
        (33, 242, 211),
        (33, 258, 291),
        (161, 258, 419),
        (177, 258, 435),
        (417, 258, 163),
        (433, 258, 179),
        (18, 36, 54),
        (82, 36, 118),
        (146, 36, 182),
        (178, 36, 150),
        (258, 36, 294),
        (306, 36, 278),
        (338, 36, 374),
        (146, 52, 166),
        (194, 52, 246),
        (242, 52, 198),
        (258, 52, 310),
        (306, 52, 262),
        (98, 84, 54),
        (146, 84, 198),
        (162, 84, 246),
        (258, 84, 342),
        (290, 84, 374),
        (306, 84, 358),
        (258, 132, 390),
        (258, 148, 406),
        (258, 164, 422),
        (306, 164, 406),
        (290, 180, 406),
        (306, 180, 390),
        (258, 212, 470),
        (322, 212, 406),
        (290, 244, 470),
        (115, 69, 54),
        (99, 85, 54),
        (147, 85, 198),
        (291, 85, 374),
        (339, 85, 262),
        (131, 117, 246),
        (371, 117, 262),
        (179, 133, 54),
        (195, 133, 70),
        (339, 133, 470),
        (147, 165, 54),
        (227, 165, 70),
        (227, 213, 54),
        (17,),
        (113,),
        (129,),
        (177,),
        (273,),
        (305,),
        (99,),
        (115,),
        (179,),
        (227,),
        (),
    ],
    (5, 2): [(18,)],
    (5, 206): [
        (406, 152, 270),
        (98, 364, 270),
        (270,),
    ],
    (5, 47): [
        (321, 18, 339, 36, 357, 54, 375),
        (177, 230, 87, 74, 251, 172, 29),
        (321, 18, 339),
        (17, 98, 115),
        (17, 90, 75),
        (470, 154, 332),
        (87, 75, 28),
        (321, 28, 349),
        (17, 172, 189),
        (17,),
        (113,),
        (98,),
        (84,),
        (75,),
        (28,),
        (172,),
        (),
    ],
    (5, 311): [
        (17, 36, 53, 122, 107, 94, 79),
        (17, 94, 79),
    ],
    (5, 208): [
        (369, 98, 275, 12, 381, 110, 287),
        (129, 98, 227, 284, 413, 382, 511),
        (17, 12, 29),
        (129, 284, 413),
        (18, 12, 30),
        (98, 284, 382),
        (403, 141, 286),
        (12,),
    ],
    (5, 175): [
        (98,),
        (),
    ],
    (5, 1580): [
        (18, 124, 110),
        (194,),
    ],
    (5, 155): [(97, 130, 227, 36, 69, 166, 199), (130, 36, 166)],
    (5, 1111): [(33, 18, 51), (193, 18, 211), (114, 68, 54), (17,), (193,), (54,), ()],
    (5, 173): [(161, 84, 245), (18, 20, 6), (18, 36, 54), (98, 36, 70),
               (65,), (18,), (98,), (130,), ()],
    (4, 202): [(54, 72, 126), (23, 9, 30), (54, 9, 63), (9,)],
    (4, 286): [(130,), (54,), (70,), ()],
    (4, 302): [(49, 6, 55, 104, 89, 110, 95), (200,)],
    (4, 2475): [(18, 20, 6), (50, 20, 38), (50,)],
    (4, 2628): [(50, 52, 6)],
    (4, 15): [
        (65, 130, 195, 52, 117, 182, 247, 40, 105, 170, 235, 28, 93, 158, 223),
        (97, 130, 227, 52, 85, 182, 215, 40, 73, 170, 203, 28, 125, 158, 255),
        (209, 130, 83, 52, 229, 182, 103, 40, 249, 170, 123, 28, 205, 158, 79),
        (225, 130, 99, 52, 213, 182, 87, 40, 201, 170, 75, 28, 253, 158, 127),
        (65, 178, 243, 52, 117, 134, 199, 40, 105, 154, 219, 28, 93, 174, 239),
        (209, 178, 99, 52, 229, 134, 87, 40, 249, 154, 75, 28, 205, 174, 127),
        (225, 178, 83, 52, 213, 134, 103, 40, 201, 154, 123, 28, 253, 174, 79),
        (17, 130, 147, 84, 69, 214, 199, 40, 57, 170, 187, 124, 109, 254, 239),
        (97, 130, 227, 84, 53, 214, 183, 40, 73, 170, 203, 124, 29, 254, 159),
        (97, 210, 179, 84, 53, 134, 231, 40, 73, 250, 155, 124, 29, 174, 207),
        (225, 210, 51, 84, 181, 134, 103, 40, 201, 250, 27, 124, 157, 174, 79),
        (65, 242, 179, 116, 53, 134, 199, 40, 105, 218, 155, 92, 29, 174, 239),
        (65, 18, 83, 132, 197, 150, 215, 40, 105, 58, 123, 172, 237, 190, 255),
        (81, 18, 67, 132, 213, 150, 199, 40, 121, 58, 107, 172, 253, 190, 239),
        (241, 18, 227, 132, 117, 150, 103, 40, 217, 58, 203, 172, 93, 190, 79),
        (209, 50, 227, 132, 85, 182, 103, 40, 249, 26, 203, 172, 125, 158, 79),
        (17, 194, 211, 132, 149, 70, 87, 40, 57, 234, 251, 172, 189, 110, 127),
        (113, 194, 179, 132, 245, 70, 55, 40, 89, 234, 155, 172, 221, 110, 31),
        (65, 242, 179, 132, 197, 118, 55, 40, 105, 218, 155, 172, 237, 94, 31),
        (177, 242, 67, 132, 53, 118, 199, 40, 153, 218, 107, 172, 29, 94, 239),
        (65, 18, 83, 148, 213, 134, 199, 40, 105, 58, 123, 188, 253, 174, 239),
        (17, 130, 147, 196, 213, 70, 87, 40, 57, 170, 187, 236, 253, 110, 127),
        (209, 130, 83, 196, 21, 70, 151, 40, 249, 170, 123, 236, 61, 110, 191),
        (17, 130, 147, 36, 53, 166, 183),
        (65, 130, 195, 36, 101, 166, 231),
        (33, 130, 163, 84, 117, 214, 247),
        (65, 18, 83, 40, 105, 58, 123),
        (17, 130, 147, 40, 57, 170, 187),
        (97, 130, 227, 40, 73, 170, 203),
        (113, 130, 243, 40, 89, 170, 219),
        (177, 130, 51, 40, 153, 170, 27),
        (17, 210, 195, 40, 57, 250, 235),
        (65, 130, 195, 184, 249, 58, 123),
        (17, 132, 149, 40, 57, 172, 189),
        (177, 132, 53, 40, 153, 172, 29),
        (65, 132, 197, 56, 121, 188, 253),
        (17, 132, 149, 72, 89, 204, 221),
        (209, 132, 85, 72, 153, 204, 29),
        (114, 52, 70, 40, 90, 28, 110),
        (130, 52, 182, 40, 170, 28, 158),
        (18, 84, 70, 40, 58, 124, 110),
        (130, 84, 214, 40, 170, 124, 254),
        (210, 84, 134, 40, 250, 124, 174),
        (130, 116, 246, 40, 170, 92, 222),
        (18, 132, 150, 40, 58, 172, 190),
        (178, 132, 54, 40, 154, 172, 30),
        (194, 132, 70, 40, 234, 172, 110),
        (18, 148, 134, 40, 58, 188, 174),
        (130, 196, 70, 40, 170, 236, 110),
        (18, 228, 246, 40, 58, 204, 222),
        (98, 228, 134, 56, 90, 220, 190),
        (98, 132, 230, 120, 26, 252, 158),
        (82, 53, 103, 41, 123, 28, 78),
        (130, 53, 183, 41, 171, 28, 158),
        (130, 85, 215, 41, 171, 124, 254),
        (130, 117, 247, 41, 171, 92, 222),
        (130, 229, 103, 41, 171, 204, 78),
        (130, 245, 119, 57, 187, 204, 78),
        (130, 85, 215, 121, 251, 44, 174),
        (33, 18, 51),
        (177, 18, 163),
        (33, 130, 163),
        (113, 130, 243),
        (17, 178, 163),
        (18, 36, 54),
        (130, 36, 166),
        (98, 84, 54),
        (130, 84, 214),
        (163, 149, 54),
        (211, 149, 70),
        (17, 40, 57),
        (33, 152, 185),
        (18, 40, 58),
        (130, 40, 170),
        (98, 56, 90),
        (18, 120, 106),
        (130, 120, 250),
        (130, 168, 42),
        (130, 184, 58),
        (130, 232, 106),
        (115, 41, 90),
        (195, 41, 234),
        (52, 40, 28),
        (84, 40, 124),
        (116, 40, 92),
        (228, 40, 204),
        (36, 56, 28),
        (84, 56, 108),
        (132, 56, 188),
        (52, 72, 124),
        (132, 72, 204),
        (244, 72, 188),
        (36, 88, 124),
        (132, 88, 220),
        (132, 120, 252),
        (84, 232, 188),
        (53, 41, 28),
        (149, 41, 188),
        (197, 41, 236),
        (85, 73, 28),
        (17,),
        (113,),
        (98,),
        (130,),
        (163,),
        (40,),
        (),
    ],
    (4, 161): [
        (65, 18, 83, 36, 101, 54, 119, 24, 89, 10, 75, 60, 125, 46, 111),
        (17, 98, 115, 36, 53, 70, 87, 24, 9, 122, 107, 60, 45, 94, 79),
        (65, 162, 227, 36, 101, 134, 199, 24, 89, 186, 251, 60, 125, 158, 223),
        (225, 50, 211, 132, 101, 182, 87, 24, 249, 42, 203, 156, 125, 174, 79),
        (65, 18, 83, 36, 101, 54, 119, 56, 121, 42, 107, 28, 93, 14, 79),
        (113, 130, 243, 196, 181, 70, 55, 88, 41, 218, 171, 156, 237, 30, 111),
        (65, 18, 83, 36, 101, 54, 119),
        (17, 130, 147, 36, 53, 166, 183),
        (65, 178, 243, 36, 101, 150, 215),
        (17, 194, 211, 132, 149, 70, 87),
        (17, 98, 115, 56, 41, 90, 75),
        (33, 246, 215, 58, 27, 204, 237),
        (65, 54, 119, 170, 235, 156, 221),
        (65, 118, 55, 170, 235, 220, 157),
        (17, 70, 87, 24, 9, 94, 79),
        (225, 180, 85, 26, 251, 174, 79),
        (17, 36, 53, 42, 59, 14, 31),
        (145, 36, 181, 42, 187, 14, 159),
        (145, 52, 165, 58, 171, 14, 159),
        (65, 18, 83),
        (17, 98, 115),
        (33, 130, 163),
        (65, 162, 227),
        (130, 84, 214),
        (178, 132, 54),
        (194, 132, 70),
        (65, 54, 119),
        (65, 150, 215),
        (18, 24, 10),
        (98, 104, 10),
        (17, 10, 27),
        (33, 10, 43),
        (17, 58, 43),
        (65, 58, 123),
        (65, 90, 27),
        (65, 106, 43),
        (65, 170, 235),
        (17, 14, 31),
        (113, 14, 127),
        (209, 14, 223),
        (17,),
        (65,),
        (113,),
        (18,),
        (82,),
        (98,),
        (130,),
        (55,),
        (151,),
        (),
    ],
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
    if () in other and (r == 5 or len(duals) > 4):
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
