"""Produce affine parity witnesses for a designated vertex star."""

if __package__:
    from . import polar as p
else:
    import polar as p


def groups(words, mask, x):
    """Return a list literal for Polar.starPaid k mask x."""
    address = {int(w): i for i, w in enumerate(words) if mask >> i & 1}
    star = words[x]
    assert star and star in address
    basis, cycles = p.standard(address)
    cuts = p.m.span(basis)
    coordinates = {c: a for a, c in enumerate(cuts)}
    pool, _ = p.equations(basis + [0], cycles)
    if pool is None:
        return None
    # In the first elimination use B(c) and K as formal unknowns.
    # Enforce that B(star) has zero head bits outside the star.
    anchored = {}
    immediate = None
    for j in range(15):
        if star >> j & 1:
            continue
        t = p.reduce(p.term(coordinates[star], 1 << j), pool)[0]
        y, d = p.reduce(t, anchored)
        if y == 1:
            immediate = d ^ (1 << j)
            break
        if y:
            anchored[y.bit_length() - 1] = y, d ^ (1 << j)
    choices = []
    goal = 0
    for a, w in enumerate(cuts):
        gain, squares = p.penalties(w)
        goal += gain
        for d, loss in squares:
            t = p.term(a | (1 << len(basis)), d)
            choices.append((w, d, loss, p.reduce(t, pool)[0]))
    choices.sort(key=lambda z: -z[2])
    out = []
    while goal > 0:
        if immediate:
            proof, loss = immediate, goal
        else:
            pivots = anchored.copy()
            for idx, (_, _, loss, sig) in enumerate(choices):
                y, proof = p.reduce(sig, pivots)
                proof ^= 1 << (15 + idx)
                if y == 1:
                    break
                if y:
                    pivots[y.bit_length() - 1] = y, proof
            else:
                return None
        omit = proof & 32767
        assert not omit & star
        chosen = {}
        for j, (w, d, _, _) in enumerate(choices):
            if proof >> (15 + j) & 1:
                chosen[w] = chosen.get(w, 0) ^ d
        chosen = {w: d for w, d in chosen.items() if d}
        choices = [z for z in choices if z[0] not in chosen]
        goal -= loss
        # Only row zero is B(star). Every subsequent row receives
        # the same translation, including a row for K itself.
        rows = [star] + basis + [0]
        offset = 1 << (len(rows) - 1)
        targets = [omit] + [0] * (len(rows) - 1)
        bits = coordinates[star] << 1
        if bits.bit_count() % 2:
            bits |= offset
        equations = [(bits | 1, omit)]
        for w, d in chosen.items():
            bits = coordinates[w] << 1
            if bits.bit_count() % 2 == 0:
                bits |= offset
            equations.append(((1 << len(rows)) | bits, d))
            rows.append(w)
            targets.append(d)
        coeff = targets.copy()
        for indices, d in equations:
            for j in range(len(rows)):
                if indices >> j & 1:
                    coeff[j] ^= d
        assert not any(coeff[len(basis) + 2:])
        eq = p.cert(rows[:len(basis) + 2], coeff[:len(basis) + 2], cycles)
        assert eq
        ids = [address[w] for w in rows]
        support = sum(1 << address[w] for w in chosen)
        eqs = ", ".join(f"⟨{a}, {b}, {h}⟩" for a, b, h in eq)
        rels = ", ".join(f"⟨{indices}, {d}⟩" for indices, d in equations)
        out.append(f"⟨⟨{len(rows)}, !{ids}, !{targets}, [{eqs}], {loss}, {hex(support)}⟩, [{rels}]⟩")
    return "[" + ",\n    ".join(out) + "]"


def star4406():
    m = p.m
    words = m.chart(4, 4406, 52)
    mask = m.normals(4)[70]
    prices = [1, -2, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 0, -1, 0]
    reports = []
    for x, w in enumerate(words):
        if not x or not mask >> x & 1:
            continue
        cost = sum(v for j, v in enumerate(prices) if w >> j & 1)
        if cost >= 2:
            continue
        proof = groups(words, mask, x)
        assert proof
        reports.append(f"⟨{x}, {proof}⟩")
    assert len(reports) == 14
    certs = ",\n    ".join(reports)
    return f"""import Levine.LocalDoublePolarStar
import Levine.LocalDoublePolarVertex
import Levine.MarkedCutTests
import Levine.Quotient.Archive.Dims4
import Levine.ChartWalshSpaces

/-! At normal 70 the vertex prices sum to seven. Check every
exceptional star by an affine parity proof. -/
namespace Levine.LocalDoubleCut.Polar.Star4406

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks FiniteGame

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def mask : ℕ := {hex(mask)}

private def price : VertexPrice := ⟨!{prices}, 2, 7⟩

private def reports : List (Cells 4 × List (LinearGroup 4)) := [
    {certs}]

private def screen (x : Cells 4) := reports.any (fun z => z.1 == x)

private theorem valid : reports.all (fun z => starPaid 4406 mask z.1 z.2) = true :=
  by kernel_check_true

private theorem checked : price.test 4 4406 mask screen = true := by kernel_check_true

theorem rejects {{n : ℕ}} {{i j : Point → Fin n}} {{f : Word n → Four →ₗ[Bit] Bit}}
    (rep : Represents 4 4406 mask i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 4406))
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (high : GraphRelabel.High i j f) : False := by
  have rank := Archive.dim_of_rank (Archive.dims4 4406 (by decide) (by decide))
  apply price.excludes rep chart rank distinct odd screen checked
  intro x _ chosen a eq nz
  obtain ⟨⟨y,ws⟩,inside,same⟩ := List.any_eq_true.mp chosen
  have same' : y = x := beq_iff_eq.mp same
  subst y
  have ok : starPaid 4406 mask x ws = true := List.all_eq_true.mp valid _ inside
  exact starRejects ChartWalshPrice.Adaptive.patterns4 MarkedCutTable.all_words rep chart
    rank x ws ok high distinct a eq nz

open ChartWalshPrice.Adaptive.Pivot

def guard (next : ℕ → ℕ → Bool) (a m : ℕ) := m == mask || next a m

theorem safe {{next : ℕ → ℕ → Bool}} (ok : Spaces.Safe 4 4406 next) :
    Spaces.Safe 4 4406 (guard next) := by
  intro n i j distinct odd chart rank a m rep paid f high
  rcases Bool.or_eq_true_iff.mp paid with matched | other
  · have e : m = mask := beq_iff_eq.mp matched
    subst m
    exact (rejects rep chart distinct odd high).elim
  · exact ok i j distinct odd chart rank a m rep other f high

end Levine.LocalDoubleCut.Polar.Star4406
"""


if __name__ == "__main__":
    import argparse
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    path = p.m.ROOT / "LocalDoublePolarData" / "Star4406.lean"
    if args.write:
        path.write_text(star4406())
    elif path.read_text() != star4406():
        raise ValueError(f"generated output differs from {path}")
    print("14 star proofs " + ("written" if args.write else "reproduced"))
