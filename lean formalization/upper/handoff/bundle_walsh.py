"""Generate a price proof using packed tables on three-dimensional images.

For each image, keep only the prices used by a successful proposal.
Lean checks those prices on every triple of lifts. For a small search
tree, or an image of a different dimension, keep the original tree.
Run from the upper project with python3 -B handoff/bundle_walsh.py 5/1095.
"""
from argparse import ArgumentParser
from functools import reduce
from itertools import combinations
from operator import xor
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from adaptive_walsh import OUT, data, packed
from middle_rows import bases
from pivot_intervals import combine, ranges
import compact_walsh
import pivot_walsh


HEADER = "import Levine.ChartWalshCombined\nimport Levine.LocalDoubleGridLayouts\n"


def route(rank, axes):
    moves = []
    if axes:
        # Only the low block is read. Two controlled flips move the first
        # selected block there. The remaining flips add the others to it.
        if axes[0] != 0:
            moves.extend((j, j + rank*axes[0]) for j in range(rank))
            moves.extend((j + rank*axes[0], j) for j in range(rank))
        for a in axes[1:]:
            moves.extend((j + rank*a, j) for j in range(rank))
    return f"⟨{list(axes)}, {moves}⟩"


def routes(rank, basis):
    table = {}
    for n in range(len(basis) + 1):
        for axes in combinations(range(len(basis)), n):
            label = reduce(xor, (basis[a] for a in axes), 0)
            table[label] = route(rank, axes)
    return "⟨" + str(basis) + ", [\n  " + ",\n  ".join(table[s] for s in sorted(table)) + "]⟩"


HYBRID = "import Levine.ChartWalshHybrid\nimport Levine.ChartWalshStripes\n"


def _compact_modulus(entries, zeros):
    """First modulus preserving every lookup, including requested zero slots.

    Two addresses collide modulo n exactly when n divides their difference.
    Such a collision matters if at least one pointer is nonzero. Compute the
    positive differences in parallel by shifting a mask of larger addresses.
    No modulus below len(entries) can give all nonzero entries distinct slots.
    """
    import numpy as np

    lower = len(entries)
    top = int(max(max(entries), max(zeros, default=-1)))
    if top < lower:
        return lower
    bits = bytearray(1 + top // 8)
    for i in entries:
        bits[i >> 3] |= 1 << (int(i) & 7)
    live = int.from_bytes(bits, 'little') >> lower
    for i in zeros:
        bits[i >> 3] |= 1 << (int(i) & 7)
    occupied = int.from_bytes(bits, 'little') >> lower
    # Bit j of bad flags the distance lower+j. Two zero pointers may share.
    bad = 0
    for i in entries:
        bad |= occupied >> int(i)
    for i in zeros:
        bad |= live >> int(i)
    blocked = np.unpackbits(np.frombuffer(
        (bad << lower).to_bytes(len(bits), 'little'), dtype=np.uint8), bitorder='little')
    # Check multiples starting with 2n after excluding n itself.
    for offset in np.flatnonzero(blocked[lower:top+1] == 0):
        n = lower + int(offset)
        if not blocked[2*n::n].any():
            return n
    return top + 1


def _displaced_guide(values, count):
    """Use a small shift for each bucket of consecutive addresses.

    Occupied residues in different buckets may share a column index before
    shifting. Translate each bucket until all its occupied slots are free.
    A separate mask preserves every zero slot, including unused addresses.
    """
    width = 1 << max(0, 21 - count.bit_length())
    buckets = [[] for _ in range((len(values) + width - 1) // width)]
    mask = [0] * ((len(values) + 31) // 32)
    for i, v in enumerate(values):
        if v:
            buckets[i // width].append(i % width)
            mask[i // 32] |= 1 << (i % 32)
    shifts = [0] * len(buckets)
    occupied = 0
    for i in sorted(range(len(buckets)), key=lambda j: -len(buckets[j])):
        # Bit s of forbidden means a slot r + s is already taken.
        forbidden = row = 0
        for r in buckets[i]:
            forbidden |= occupied >> r
            row |= 1 << r
        shifts[i] = (forbidden ^ (forbidden + 1)).bit_length() - 1
        occupied |= row << shifts[i]
    assert occupied.bit_count() == count
    if occupied.bit_length() + len(shifts) + len(mask) >= len(values):
        return None
    table = [0] * occupied.bit_length()
    for i, group in enumerate(buckets):
        for r in group:
            table[shifts[i] + r] = values[i * width + r]

    def guide(xs):
        return "#[" + ",\n    ".join(packed(xs[i:i+256], 32)
                                     for i in range(0, len(xs), 256)) + "]"

    return (f"fun j => let i := j % {len(values)}; "
            f"if (readGuide {guide(mask)} (i / 32)).testBit (i % 32) then "
            f"readGuide {guide(table)} (readGuide {guide(shifts)} (i / {width}) + i % {width}) "
            "else 0")


def addresses(r, ss, exceptions, compact=False, *, displaced=False):
    """Index the lifts in basis order. Missing hints default to zero."""
    entries, zeros = {}, []
    for dual, pointer in exceptions.items():
        if len(dual) != (1 << len(ss))-1:
            continue
        tails = {v % 16: v >> 4 for v in dual}
        if all(s in tails for s in ss):
            i = sum(tails[s] << (j*r) for j, s in enumerate(ss))
            if not pointer:
                zeros.append(i)
                continue
            assert i not in entries
            entries[i] = pointer
    if not entries:
        return "fun _ => 0"
    if compact and len(entries) >= 5:
        n = _compact_modulus(entries, zeros)
        values = [0]*n
        for i,a in entries.items():
            values[i%n] = a
        if displaced and r == 6 and len(ss) == 3 and len(entries) >= 1024:
            lookup = _displaced_guide(values, len(entries))
            if lookup is not None:
                return lookup
        pages = ",\n    ".join(packed(values[i:i+256], 32) for i in range(0,n,256))
        return f"fun j => readGuide #[{pages}] (j % {n})"
    cases = [f"      | {i} => {a}" for i, a in sorted(entries.items())]
    return "fun j => match j with\n" + "\n".join(cases) + "\n      | _ => 0"


def convert(body, r, k, exceptions=None, dim=3, compact=False):
    sparse = exceptions is not None
    if sparse:
        body = body.replace("evidence.fast scores", "evidence.cached scores")
        body = body.replace("Pivot.Stream.fast_safe", "Pivot.Stream.cached_safe")
        guard = re.search(r"Pivot.Spaces.check \d plan (.+?) hints", body)[1]
        proof = body.split(" hints valid_prices\n    ", 1)[1].split(" all_lifts", 1)[0]
    name = re.search(r"namespace Levine.ChartWalshPrice\.(\w+)", body)[1]
    if r not in (4, 5, 6):
        raise ValueError("a verified rotation is needed for this rank")
    prefix, raw = body.split("private def hints : Guide := #[", 1)
    words = [int(s, 16) for s in raw.split("]", 1)[0].split(",")]
    block = [0]*67

    def get(i):
        return (words[i//256] >> (32*(i % 256))) & 0xffffffff

    def copy_tree(i, j, degree):
        v = get(i)
        if v < 256 or v % 256 == 0:
            block[j] = v
            return
        a = len(block)
        block[j] = (v & 255) + a*256
        block.extend([0]*degree)
        for h in range(degree):
            copy_tree(v//256+h, a+h, degree)

    def prices(i, degree):
        v = get(i)
        if v < 256:
            return {v}, 1
        if v % 256 == 0:
            if sparse:
                return set(), 1
            raise ValueError("expected only prices")
        used = set()
        num = 1
        for j in range(degree):
            p, n = prices(v//256+j, degree)
            used.update(p)
            num += n
        return used, num

    header = HYBRID if sparse else HEADER
    rot, ok = f"grid{r}.rotate", f"layout{r}.rotate"
    if r == 6:
        header += "import Levine.ChartWalshRotation\n"
        rot, ok = "rotation6", "rotation6_ok"
    text = header + "import Levine.ChartWalshIntervals\n" + prefix
    text += "open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals\n\n"
    patterns = []
    for i, ss in enumerate(bases()):
        degree = 2**len(ss)
        selected, n = prices(i, degree)
        if len(ss) == dim and n >= (20 if dim == 2 else 160):
            text += f"private def scheme{i} : Scheme {dim*r} := {routes(r, ss)}\n\n"
            if sparse:
                addr = addresses(r, ss, exceptions, compact)
                text += f"private def addr{i} : ℕ → ℕ := {addr}\n\n"
                patterns.append(f"  | {i} => some ⟨scheme{i}, {sorted(selected)}, addr{i}⟩")
            else:
                patterns.append(f"  | {i} => some (scheme{i}, {sorted(selected)})")
        else:
            copy_tree(i, i, degree)
    if not patterns:
        raise ValueError("no large three-dimensional images")
    kind = f"Sparse.Entry {dim*r}" if sparse else f"Scheme {dim*r} × List ℕ"
    text += f"private def bank (p : FourSubspaces.Index) : Option ({kind}) :=\n  match p.val with\n"
    text += "\n".join(patterns) + "\n  | _ => none\n\n"
    hints = ",\n  ".join(packed(block[i:i+256], 32) for i in range(0, len(block), 256))
    text += f"private def hints : Guide := #[\n  {hints}]\n\n"
    text += f"private theorem valid : fastValid {r} {k} plan = true := by kernel_check_true\n"
    ns = "Pivot.Parallel.Bundle"
    if sparse:
        ns += ".Sparse"
    else:
        guard, proof = ".none", "True.intro"
    if compact:
        assert sparse
        text = "import Levine.ChartWalshBasic\n" + text
        ns += ".Basic"
    check = f"{ns}.test {rot} plan {guard} hints bank"
    text += f"private def testImage := atIndex ({check})\n\n"
    parts = []
    groups = [(0, 51), (51, 56), (56, 61), (61, 67)]
    if sparse:
        groups = [(i, min(j, 51)) for i, j in ranges(body, 420) if i < 51]
        groups += [(i, min(i+2, 67)) for i in range(51, 67, 2)]
    if r == 6:
        groups = [(i, min(j, 51)) for i, j in ranges(body, 400) if i < 51]
        groups += [(i, i+1) for i in range(51, 67)]
    if dim == 2:
        groups = [(i, min(i+4, 51)) for i in range(0, 51, 4)] + [(51,67)]
    for i, j in groups:
        parts.append(f"part{i}")
        text += f"private theorem part{i} : Segment testImage {i} {j} :=\n  @segment _ {i} {j-i} (by kernel_check_true)\n"
    return text + f"""
private theorem covered (p : FourSubspaces.Index) : {check} p = true :=
  ChartWalsh.Intervals.all {combine(parts)} p

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  {ns}.checked_of_tests (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan {guard} hints valid {proof} (rot:={rot}) {ok} bank covered

end Levine.ChartWalshPrice.{name}
"""


def emit(rows, weights, r, k, out=OUT, tag=""):
    kind = {"": "Pivot", "c": "StreamCompact", "l": "StreamLinearPivot",
            "w": "StreamWeightedPivot"}[tag]
    name = f"{kind}{r}_{k}.lean"
    with TemporaryDirectory() as tmp:
        exceptions = None
        if tag:
            exceptions = compact_walsh.emit(rows, weights, r, k, Path(tmp), stream=True,
                                             linear=tag == "l", weighted=tag == "w")
        else:
            pivot_walsh.emit(rows, weights, r, k, Path(tmp))
        proposal = (Path(tmp) / name).read_text()
    (out / name).write_text(convert(proposal, r, k, exceptions))


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="[c|l|w]rank/index")
    rows, weights = data()
    for key in parser.parse_args().keys:
        tag = key[:1] if key.startswith(("c", "l", "w")) else ""
        emit(rows, weights, *map(int, key.removeprefix(tag).split("/")), tag=tag)
