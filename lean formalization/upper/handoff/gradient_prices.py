"""Find small signed-cut certificates for the ten forms of row 16.

Run with NumPy. The resulting Lean files need only the Lean project.
The generator suggests where to use signs and bounds on the spread.
All signs, all character costs and the totals are checked in Lean.
"""
from functools import lru_cache
from itertools import product
import numpy as np
from gradient_signs import forest
from rank_seven_orbits import classify, OUT
from rank_seven_thirteen import span, pack


def cube(rows):
    return np.array(span(rows), dtype=np.int32)


A = cube([21845,26214,30840,32640])
R = cube([1 << i for i in [11,9,8,7,5,4,3,2,1,0]])
Z = np.arange(1024)
D = R[:,None] ^ A[None,:]
syndrome = np.full(32768, -1, np.int32)
syndrome[D.ravel()] = Z.repeat(16)
syndrome[32767 ^ D.ravel()] = Z.repeat(16)
assert syndrome.min() == 0
pop = np.array([v.bit_count() for v in range(32768)], dtype=np.int16)


@lru_cache(None)
def scores(c):
    return np.ptp(pop[c & D],axis=1)


def options(rows):
    d = len(rows)
    _, n, _, _ = forest(rows)
    B = (np.array(rows)[:,None] >> np.arange(15)) & 1
    B *= 1 - 2 * ((np.array(n) >> np.arange(d)[:,None]) & 1)
    x = np.array(list(product([0,1,-1], repeat=d)))
    active = (x != 0) @ (1 << np.arange(d))
    neg = (x < 0) @ (1 << np.arange(d))
    G = x @ B
    keep = (abs(G) <= 1).all(1) & ((neg & (active & -active)) == 0)
    keys = [[] for u in range(1 << d)]
    for u, k in zip(active[keep], syndrome[(G[keep] < 0) @ (1 << np.arange(15))]):
        keys[u].append(k)
    assert all(keys)
    return keys


def estimates(rows, special):
    cuts, keys = cube(rows), options(rows)
    if special:
        w = 8 * pop + 3 * pop[A[1] & np.arange(32768)]
        raw = w[cuts[:,None] & A[None,:]].max(1)
        signed = np.array([[np.ptp(w[c & D[4 ^ np.array(ks)]],axis=1).max()]
                           for c,ks in zip(cuts,keys)])
        limit = 16 * 18 * len(cuts) // 5
    else:
        raw = 8 * pop[cuts[:,None] & A[None,:]].max(1)
        signed = 8 * np.array([scores(c)[np.array(ks)[:,None] ^ Z[None,:]].max(0)
                               for c,ks in zip(cuts,keys)])
        limit = 48 * len(cuts)
    excess = np.flatnonzero(signed.sum(0) > limit)
    assert not special or not len(excess)
    assert list(excess) in ([],[4])
    margin = np.full(signed.shape[1],raw.sum() - limit,dtype=np.int64)
    margin[excess] = 0
    improvement = raw[:,None] - signed
    assert improvement.min() >= 0
    selected = {}
    while margin.max() > 0:
        rank = improvement @ np.maximum(0,margin)
        u = int(np.argmax(rank))
        assert rank[u] > 0
        margin -= improvement[u]
        improvement[u] = 0
        selected[u] = int.from_bytes(signed[u].astype('<u4').tobytes(), 'little')
    return pack(list(map(int,raw)),11), selected, len(excess) != 0


def emit(i, rows, special=False, out=OUT, family="Sixteen"):
    d = len(rows)
    n = 1 << d
    plain, chosen, skip = estimates(rows, special)
    assert skip == (family == "Sixteen" and i == 3 and not special)
    mask = sum(1 << t for t in chosen)
    cases = "\n".join(f"  | {t} => ({(t & -t).bit_length()-1}, {hex(w)})"
                      for t,w in sorted(chosen.items()))
    name = "Special" if special else f"Price{i}"
    price = "exceptional" if special else "uniform"
    hole = "(some 4)" if skip else "none"
    size = 16
    blocks = "\n\n".join(f"""private theorem block{j} :
    (((List.finRange {n}).drop {j}).take {size}).all trial = true := by kernel_check_true"""
                          for j in range(0, n, size))
    glue = "\n".join(f"  apply append_checks _ trial {j} {size} block{j}"
                     for j in range(0, n, size))
    # The range lemmas evaluate each small interval independently.
    if family != "Sixteen":
        blocks = "\n\n".join(f"""private theorem block{j} :
    SpaceCensus.CensusTable.Holds scan {j} {j+size} :=
  @SpaceCensus.CensusTable.tile _ {j} {size} (by kernel_check_true)"""
                          for j in range(0,n,size))
        parts = [f"block{j}" for j in range(0,n,size)]
        while len(parts)>1:
            parts = [f"(SpaceCensus.CensusTable.join {x} {y})"
                     for x,y in zip(parts[::2],parts[1::2])]
        checked = f"""private def scan (j : ℕ) : Bool :=
  if h : j < {n} then trial ⟨j,h⟩ else false

{blocks}

private theorem tested : ∀ u, trial u = true := by
  intro u
  have ht := {parts[0]} u.val (Nat.zero_le _) u.isLt
  simpa only [scan,dif_pos (show u.val < {n} from u.isLt)] using ht"""
    else:
        checked = f"""{blocks}

private theorem tested : ∀ u, trial u = true := by
  apply checks_of_list
  change ((List.finRange {n}).drop 0).all trial = true
{glue}
  kernel_check_true"""
    arg = "" if special else " (z : Fin 1024)" + (" (hz : z ≠ 4)" if skip else "")
    z = "4" if special else "z"
    idx = "0" if special else "z"
    neq = "(fun h => hz (Option.some.inj h.symm))" if skip else "(by simp)"
    (out / f"{name}.lean").write_text(f"""import Levine.GradientBatches
import Levine.RankSeven{family}.Sign{i}

namespace Levine.RankSeven.{family}.{name}

open GradientLanes Sign{i}
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def selected : ℕ → Fin {d} × ℕ
{cases}
  | _ => (0,0)

private def plan : GradientLanes.Page {d} := ⟨{hex(plain)}, {hex(mask)}, selected⟩

private def trial := plan.check {price} a n form.rows

{checked}

private theorem total : plan.total {price} {hole} = true := by kernel_check_true

theorem paid (active : Active form){arg} : Paid form a n {z} :=
  plan.paid {price} form (by decide) tested {hole} total {idx} {neq} active

end Levine.RankSeven.{family}.{name}
""")
    print(name, n, len(chosen), flush=True)


if __name__ == "__main__":
    for i, (_, rows) in enumerate(classify()[1]):
        emit(i, rows)
        if i == 3:
            emit(i, rows, True)
