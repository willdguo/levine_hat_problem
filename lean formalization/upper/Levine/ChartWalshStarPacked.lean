import Levine.ChartWalshStarSearch

/-! Verify a whole table of vertex prices by a single integer identity.
The digit bound rules out carries. Only the constant digit is charged. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open SevenProduct LocalDoubleCut.Spectrum PhysicalCutMasks
open private singleton from Levine.LocalDoubleSpectrum

def Price.fast (r k h : ℕ) (z : Price) :=
  let n := 2^(r+4)
  let a := stars r k z.star
  let v := LocalStarPrice.fee h 0 (.star z.star)
  LocalDoubleCut.Spectrum.ready z.star &&
    decide (z.table.mass = 80 ∧ -256 ≤ v ∧ v ≤ 256 ∧ a < Packed.wordBase^n ∧
      (z.table.upper : ℤ) = 256*(Packed.ones n : ℤ) + (a : ℤ) + v)

set_option maxHeartbeats 1000000 in
theorem Price.of_fast {r k h : ℕ} {z : Price} (ok : z.fast r k h = true) :
    z.check r k h = true := by
  obtain ⟨ready,ok⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨mass,lo,hi,small,eq⟩ := of_decide_eq_true ok
  let a := stars r k z.star
  let v := LocalStarPrice.fee h 0 (.star z.star)
  let f := fun x : Cells r =>
    (256 + (Packed.digit a x.val : ℤ) + if x.val = 0 then v else 0).toNat
  have bounds (x : Cells r) : Packed.digit a x.val < Packed.marker := by
    unfold a stars
    rw [read_clip _ x]
    have lim (w : ℕ) : Packed.digit w x.val < Packed.wordBase := Nat.mod_lt _ (by decide)
    have sub (w : ℕ) : Packed.digit w x.val - Packed.marker < Packed.marker := by
      have lt := lim w
      unfold Packed.marker Packed.wordBase at *
      omega
    exact sub _
  have digit (x : Cells r) : (f x : ℤ) =
      256 + (Packed.digit a x.val : ℤ) + if x.val = 0 then v else 0 := by
    have low : -256 ≤ v := lo
    dsimp only [f]
    apply Int.toNat_of_nonneg
    split <;> omega
  have smallf (x : Cells r) : f x < Packed.wordBase := by
    have high : v ≤ 256 := hi
    have lt := bounds x
    have eqx := digit x
    unfold Packed.marker at lt
    unfold Packed.wordBase
    split at eqx <;> omega
  have upper : z.table.upper = pack f := by
    apply Int.ofNat_inj.mp
    rw [of_pack]
    simp only [digit, Packed.vector_add, Packed.constant, singleton,
      Packed.decode_vector _ a small]
    exact eq
  refine Bool.and_eq_true_iff.mpr ⟨ready,List.all_eq_true.mpr ?_⟩
  intro x _
  apply decide_eq_true
  rw [profit, mass, upper, read_pack _ smallf, digit]
  change 16 * (↑(80 : ℕ) : ℤ) - 5 * (256 + (Packed.digit a x.val : ℤ) +
    if x.val = 0 then v else 0) =
    5 * (-(Packed.digit a x.val : ℤ) - if x.val = 0 then v else 0)
  omega

def Pool.fast (r k : ℕ) (pool : Pool) :=
  pool.entries.all (fun z => z.2.fast r k (r+4-z.1))

theorem Pool.of_fast {r k : ℕ} {pool : Pool} (ok : pool.fast r k = true) :
    pool.valid r k = true :=
  List.all_eq_true.mpr fun z mem => Price.of_fast (List.all_eq_true.mp ok z mem)

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
