import Levine.RankSixSigned.Numeric

/-! For each discarded orientation the sum of the sixteen-character ranges
over local words is at most six times the number of words. -/
namespace Levine.RankSixSigned

set_option maxRecDepth 16384
set_option exponentiation.threshold 4096

open Anchor GradientPacked GradientPackedTable GradientMask SpaceCensus.Packed Finset
open scoped BigOperators

theorem Certificate.distance_total (c : Certificate) (z : Fin 1024) (other : z ≠ c.row.survivor) :
    (∑ x : Fin (2^c.row.layout.count), distanceRange (c.row.layout.cutAt x.val)
      (pack (CensusOrientation.bitRepresentative z) ^^^ c.row.layout.negAt x.val)) ≤
      6 * ((2^c.row.layout.count : ℕ) : ℤ) := by
  let r := c.row
  obtain ⟨tags, mask⟩ := Bool.and_eq_true_iff.mp c.checked
  have row (x : Fin (2^r.layout.count)) :
      distanceRange (r.layout.cutAt x.val)
        (pack (CensusOrientation.bitRepresentative z) ^^^ r.layout.negAt x.val) ≤
        (value (r.width x) (code z) : ℤ) := by
    let p := bank r.tags[x.val]!
    let k := GradientSyndrome.key (r.layout.negAt x.val)
    have same : p.cut = r.layout.cutAt x.val :=
      beq_iff_eq.mp (List.all_eq_true.mp tags x (List.mem_finRange x))
    rw [translated_range _ _ _ _ (GradientSyndrome.key_equivalent _ _), ← same,
      Input.width, value_shift]
    exact table_bound p.cut p.table p.checked (xorIndex z k)
  have off : (2^r.survivor.val : ℕ).testBit z.val = false := by
    have ne : r.survivor.val ≠ z.val := fun h => other (Fin.ext h.symm)
    simp [ne]
  have active : nativeMask.testBit z.val = true :=
    (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
  have bit := congrArg (fun a : ℕ => a.testBit z.val) (beq_iff_eq.mp mask)
  change (((below r.total (6*2^r.layout.count+1) ||| 2^r.survivor.val) &&& nativeMask).testBit z.val) =
    nativeMask.testBit z.val at bit
  simp only [Nat.testBit_and, Nat.testBit_or, off, active, Bool.and_true, Bool.or_false] at bit
  have bound := Nat.le_of_lt_succ ((below_spec _ _ (code z)).mp bit)
  rw [r.value_total, List.map_ofFn, List.sum_ofFn] at bound
  exact (sum_le_sum (s := univ) (fun x _ => row x)).trans (by exact_mod_cast bound)

end Levine.RankSixSigned
