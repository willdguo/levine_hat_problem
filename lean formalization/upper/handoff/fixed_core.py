"""Share a projected graph proof across the indicated spaces on chart 5/62.

Deleting five coordinates yields the K5 cut space. Each retained column
has a unique possible pair of endpoint stars meeting only on that column.
In each smaller chart we check separation, containment, and the total
independently. The graph lemma and every proposed width remain checked in
Lean. Subspaces that fail these tests go to the fixed graph search.
"""
import numpy as np

import fixed_bridge as fb
import fixed_flat
import fixed_space as f


def describe(k):
    address = f.space(5, k, ())
    bridges = [1 << i for i in range(15) if 1 << i in address]
    core = [word for word in address if not word & sum(bridges)]
    return address, bridges, core


def planes(profile):
    _, width, data = fixed_flat._pack(profile)
    packed = int(data, 16)
    return "[" + ", ".join(hex((packed >> (1024 * i)) % 2**1024) for i in range(width)) + "]"


def shape(bridges, patterns):
    """Find endpoint labels and a single anchor adjacent to each chosen left endpoint."""
    keep = 32767 ^ sum(bridges)
    labels = [i for i in range(15) if (keep >> i) & 1]
    pairs = {}
    for i in labels:
        options = [(x, y) for x in patterns for y in patterns if x < y and x & y == 1 << i]
        if len(options) != 1:
            raise ValueError(f"edge {i} has {len(options)} candidate pairs")
        pairs[i] = options[0]

    def link(root, e):
        for end in pairs[e]:
            if end == root:
                return end, 0
            if (root & end).bit_count() == 1:
                return end, (root & end).bit_length() - 1
        return None

    for anchor in labels:
        for root in pairs[anchor]:
            left, right, path = [0] * 15, [0] * 15, [0] * 15
            for i in labels:
                choice = link(root, i)
                if not choice:
                    break
                left[i], path[i] = choice
                right[i] = pairs[i][0] ^ pairs[i][1] ^ left[i]
            else:
                if left[anchor] == root:
                    return labels, left, right, path, anchor
    raise ValueError("no usable core anchor")


def classify(k, spaces):
    """Each row of costs is the widened width for one cut, translated by its offset."""
    full, bridges, words = describe(k)
    labels, left, _, path, anchor = shape(bridges, words)
    costs = np.zeros((512, 1024), dtype=np.int32)
    for c, x in full.items():
        shift = sum(1 << i for i in labels if left[i] != left[anchor] and (c >> path[i]) & 1)
        costs[x] = fb.envelope(c, bridges)[np.arange(1024) ^ fb.signed.Z[shift]]
    shared, others = [], []
    for d in spaces:
        addr = f.space(5, k, d)
        separated = len({tuple((c >> e) & 1 for c in addr) for e in labels}) == len(labels)
        bill = costs[list(addr.values())].sum(axis=0)
        if separated and bill.max() <= 6 * len(addr):
            shared.append(d)
        else:
            others.append(d)
    return shared, others


def tests_for(address):
    """An address basis witnesses the separation of all distinct retained columns."""
    span, tests = {0}, []
    for x in address.values():
        if x not in span:
            tests.append(x)
            span |= {x ^ u for u in span}
    return tests


def full_space(k):
    addr, bs, words = describe(k)
    _, left, right, path, anchor = shape(bs, words)
    rows = []
    for c, x in addr.items():
        table = fb.envelope(c, bs)
        lo, hi, _ = fb.signed.width(c)
        rows.append(f'''private def b{x} : LowSigned.FastSheets.Bracket :=
  ⟨{c}, {planes(lo)}, {planes(hi)}, {planes(table)}, by kernel_check_true⟩

private def s{x} : Bridge.Sheet geo.free :=
  ⟨b{x}.original.profile, by kernel_check_true⟩
''')
    tests = tests_for(addr)
    free = [b.bit_length() - 1 for b in bs]
    m = sum(1 << x for x in addr.values())
    name = f.module(5, k, ())
    text = f'''namespace Levine.FixedSpaces.{name}
open ChartWalshPrice.Adaptive.Pivot
open CoreCut
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

def target : Nat := {hex(m)}

private def geo : Shape :=
  ⟨{32767^sum(bs)}, {words}, !{left}, !{right}, {anchor}, !{path}, {free}⟩

private theorem separated : GraphCutSpan.Fixed.separates 5 {k} target geo.keep {tests} = true :=
  by kernel_check_true
private theorem containedOk : contained 5 {k} target geo = true := by kernel_check_true
private theorem geometry : geo.check = true := by kernel_check_true

'''
    text += "\n".join(rows)
    vals = ", ".join(f"s{x}" for x in range(512))
    text += f'''
private def sheets : Array (Bridge.Sheet geo.free) := #[{vals}]
private def bank (x : PhysicalCutMasks.Cells 5) := sheets[x.val]?.getD s0
private theorem price : checked (a:=geo) {k} target bank = true := by kernel_check_true

theorem safe : Spaces.Safe 5 {k} (GraphCutSpan.Fixed.gate target) :=
  CoreCut.safe (a:=geo) (bank:=bank) separated containedOk geometry price

end Levine.FixedSpaces.{name}

'''
    return text


def block(k, d):
    name = f.module(5, k, d)
    addr = f.space(5, k, d)
    m = sum(1 << i for i in addr.values())
    tests = tests_for(addr)
    full = f.module(5, k, ())
    return f'''
namespace Levine.FixedSpaces.{name}
open ChartWalshPrice.Adaptive.Pivot CoreCut
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

def target : Nat := {hex(m)}

private theorem sep : GraphCutSpan.Fixed.separates 5 {k} target {full}.geo.keep {tests} = true :=
  by kernel_check_true
private theorem subsetOk : contained 5 {k} target {full}.geo = true := by kernel_check_true
private theorem paid : checked (a:={full}.geo) {k} target {full}.bank = true := by kernel_check_true

theorem safe : Spaces.Safe 5 {k} (GraphCutSpan.Fixed.gate target) :=
  CoreCut.safe (a:={full}.geo) (bank:={full}.bank) sep subsetOk {full}.geometry paid

end Levine.FixedSpaces.{name}
'''


def module(k, shared):
    if () not in shared:
        raise ValueError("the full chart must pass before sharing its profile bank")
    text = full_space(k) + "".join(block(k, d) for d in shared if d)
    return ("import Levine.GraphCoreCut\nimport Levine.RankThreeFastBracket\n"
            "import Levine.LowSignedBrackets\n\n" + text)
