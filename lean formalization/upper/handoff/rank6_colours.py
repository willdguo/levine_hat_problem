"""Generate upper bounds by the sign of one edge in rank-six chart 251.

The generator also checks the integer inequalities directly. Lean
recomputes the prices, orientation widths and Walsh bounds from the
tables, including the chart address of every cut.
"""
from pathlib import Path
import sys

import middle_rows
import rank6_signed_data as data


SLOTS = (0, 2, 4, 6)
FREE = tuple(sum((i >> j & 1) << u for j, u in enumerate(SLOTS)) for i in range(16))
NORMALS = (0, 36, 52, 136)
KEYS = (0, 10, 48, 58)


def price(z):
    weights = [1, 0, 0, 1, 1, 0, 0, int(z in (10, 58)), 1, 0, 0, 1, 1, 0, 0]
    edge = [sum(w for w, h in zip(weights, data.characters[1:]) if h >> u & 1)
            for u in range(15)]
    costs = [0] * 32768
    for i in range(1, len(costs)):
        costs[i] = costs[i & (i-1)] + edge[(i & -i).bit_length()-1]
    return weights, edge, costs


def words():
    return [middle_rows.section(w) ^ c for w in middle_rows.span(
        middle_rows.entries(6)[251]) for c in middle_rows.SIMPLEX]


def ledger(z):
    costs = price(z)[2]
    rows = []
    for c in words():
        o = 0 if c & 2 else data.orients[z % 32 + 64 * (z // 32)]
        caps = [0] * 8
        for y in FREE:
            vals = [costs[c & (o ^ y ^ r)] for r in data.characters]
            width = max(vals) - min(vals)
            for u in SLOTS:
                j = u + (y >> u & 1)
                caps[j] = max(caps[j], width)
        rows.append(caps)
    return rows


def walsh(xs):
    xs = list(xs)
    step = 1
    while step < len(xs):
        for j in range(len(xs)):
            if not j & step:
                a, b = xs[j], xs[j+step]
                xs[j], xs[j+step] = a+b, a-b
        step *= 2
    return xs


def verify(rows, z, d):
    keep = [x for x in range(1024) if (x & d).bit_count() % 2 == 0]
    budget = 32 * sum(price(z)[0]) * len(keep)
    peak = 10 * sum(max(rows[x]) for x in keep) - budget
    nums = []
    cs = words()
    for u in SLOTS:
        base = sum(rows[x][u]+rows[x][u+1] for x in keep)
        assert 5 * base <= budget
        gap = [0] * 1024
        for x in keep:
            gap[x] = rows[x][u] - rows[x][u+1]
        large = [a for a, coeff in enumerate(walsh(gap)) if 5*(base+abs(coeff)) > budget]
        nums.append(len(large))
        for a in large:
            assert all((a & x).bit_count() % 2 == 0 for x in keep if not cs[x] & (2 | 1 << u)), (z,d,u,a)
    print(z, d, peak, nums, flush=True)


def packed(values, width):
    assert all(0 <= v < 2 ** width for v in values)
    return hex(sum(v << (width*j) for j, v in enumerate(values)))


def array(values, n=16):
    return '#[\n' + ',\n'.join(
        '  ' + ', '.join(map(str, values[j:j+n])) for j in range(0,len(values),n)) + ']'


HEADER = """
namespace Levine.RankSixSigned.Colours

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

"""
END = '\nend Levine.RankSixSigned.Colours\n'


def combine(start, stop, step):
    if stop-start == step:
        return f'step{start}'
    mid = (stop+start)//2
    return f'(combine {combine(start,mid,step)} {combine(mid,stop,step)})'


def emit_columns(dest):
    cs = words()
    text = 'import Levine.RankSixSigned.LedgerPlanes\n' + HEADER
    text += """open GraphCutSpan.Kernel Prices

def fields (u : Fin 15) : ℕ :=
  match u.val with
"""
    for u in range(15):
        col = sum(((c >> u) & 1) << x for x,c in enumerate(cs))
        text += f'  | {u} => {col:#x}\n'
    text += '  | _ => 0\n\n'
    step = 64
    for j in range(0,1024,step):
        text += f"""private theorem step{j} : Segment (matchAt fields) {j} {j+step} :=
  @segment _ {j} {step} (by kernel_check_true)

"""
    text += f"""theorem matchesFields : Reads fields :=
  reads_of_segment {combine(0,1024,step)}
"""
    (dest/'LedgerColumns.lean').write_text(text + END)


def emit(dest, z, rows):
    name = f'price{z}'
    weights, edge, costs = price(z)
    text = 'import Levine.RankSixSigned.LedgerColumns\n' + HEADER
    text += """open GradientPacked Prices
open FixedSpaces.Bridge (options)

private def caps (u : Fin 15) (b : Bool) : Planes :=
  match u.val + b.toNat with
"""
    for k in range(8):
        text += f'  | {k} => {data.pl([r[k] for r in rows])}\n'
    text += f"""  | _ => []

def {name} : Ledger where
  price := ⟨{packed(weights,32)}, {packed(edge,32)},
    {array(costs[:256])},
    {array(costs[::256])}⟩
  bounds := caps

private theorem good : reasonable {name} = true := by kernel_check_true

"""
    order = sorted(FREE, key=lambda k: tuple((k>>u)&1 for u in SLOTS))
    for y in order:
        lo, hi = [], []
        for c in words():
            o = 0 if c & 2 else data.orients[z % 32 + 64 * (z // 32)]
            vals = [costs[c & (o ^ y ^ r)] for r in data.characters]
            lo.append(min(vals))
            hi.append(max(vals))
        text += f"""private def low{y} : Planes := {data.pl(lo)}
private def high{y} : Planes := {data.pl(hi)}
private theorem passed{y} : test {name} fields {z} {y} low{y} high{y} = true := by
  kernel_check_true

"""
    text += f"""theorem checked{z} : {name}.Checked {z} := by
  apply checked matchesFields good (by decide +kernel)
  intro y hy
  have order : options free 0 = {order} := by decide
  rw [order] at hy
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hy
  rcases hy with {'|'.join(['rfl']*16)}
"""
    for y in order:
        text += f'  · exact ⟨_,_,passed{y}⟩\n'
    (dest/f'Ledger{z}.lean').write_text(text + END)
    for d in NORMALS:
        text = f'import Levine.RankSixSigned.Ledger{z}\n' + HEADER
        cheap = d == 36 or z in (10,58)
        if not cheap:
            for u in SLOTS:
                text += f"""private theorem slot{u} : {name}.test (hubMask {d}) {u} = true := by
  kernel_check_true

"""
        text += f"""theorem resolved{z}_{d} : {name}.resolves (hubMask {d}) := by
"""
        if cheap:
            text += '  exact Or.inl (by kernel_check_true)\n'
        else:
            text += """  right
  intro u hu
  simp only [free,List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with rfl|rfl|rfl|rfl
  · exact slot0
  · exact slot2
  · exact slot4
  · exact slot6
"""
        (dest/f'Colour{z}_{d}.lean').write_text(text+END)


def collect(dest, d):
    text = ''.join(f'import Levine.RankSixSigned.Colour{z}_{d}\n' for z in KEYS)
    text += f'import Levine.RankSixSigned.Keys{d}\n' + HEADER
    text += f"""open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks

theorem contact{d} {{n : ℕ}} {{i j : Point → Fin n}} {{f : Word n → Four →ₗ[Bit] Bit}}
    (different : ∀ v, i v ≠ j v) (rep : Represents 6 251 (hubMask {d}) i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) :
    ∀ u : Fin 15, touchesHub i j (numbered u) := by
  apply all_incident different rep chart rank high Envelopes.sheets
    Envelopes.correct Envelopes.keys{d}
  intro z hz
  rcases hz with rfl|rfl|rfl|rfl
"""
    for z in KEYS:
        text += f'  · exact ⟨price{z},checked{z},resolved{z}_{d}⟩\n'
    (dest/f'Contact{d}.lean').write_text(text+END)


if __name__ == '__main__':
    dest = Path(sys.argv[1]) if len(sys.argv)>1 else data.out
    dest.mkdir(exist_ok=True)
    emit_columns(dest)
    for z in KEYS:
        rows = ledger(z)
        for d in NORMALS:
            verify(rows, z, d)
        emit(dest, z, rows)
    for d in NORMALS:
        collect(dest,d)
