import Levine.RankSevenData.CoreArithmetic

/-! Several chart words can give the same marked cut. On each such class
the loss depends only on the exterior choice. One comparison of bit planes
therefore checks the upper estimate for the whole class of words. -/

namespace Levine.RankSeven.CorePriceCells

open Anchor Quotient QuotientBridge CutSpace FiniteGame GraphicMinor GradientMask SpaceCensus SpaceCensus.Packed
open LowSigned CoreProfile Finset
open scoped BigOperators Classical
open private pop_sum from Levine.RankSevenCoreScore
open private cut_word from Levine.RankSevenData.CoreProfile
open private read_value from Levine.RankSevenCaps

theorem counts (k : Fin 37) (cols : Fin 15 → ℕ) (columns : BitScores.edgeMask k = cols)
    (planes : Fin 16 → List ℕ) (lookup : BitScores.termWith cols 0 = planes)
    (cut : Code → ℕ) (read : ∀ z : Q, cut (encoded z) = pack (Ambient.packed 7 k.val z))
    (w : Code) (a : Fin 16) : value (planes a) w = pop15 (cut w &&& simplexMask a.val) := by
  let z := vector w
  have roundTrip : encoded z = w := encoded_vector w
  rw [←roundTrip,read]
  apply Int.ofNat_inj.mp
  rw [pop_sum]
  have eval := BitScores.term_at k 0 a z
  rw [BitScores.term,columns,lookup] at eval
  rw [eval]
  apply sum_congr rfl
  intro v _
  have eq := congrFun (cut_word (Ambient.packed 7 k.val z)) v
  change (pack (Ambient.packed 7 k.val z)).testBit (numbered.symm v).val = _ at eq
  simp only [BitScores.weight, Fin.val_zero, Nat.succ_ne_zero, Nat.add_one, eq_comm (a := 0), ite_false, one_mul]
  simp only [cutBits, Nat.testBit_and, eq, simplex_bit, numbered.apply_symm_apply]

structure Classes {m : ℕ} (tags : Code → WordCode m) where
  size : ℕ
  index : Code → Fin size
  code : Fin size → WordCode m
  scope : Fin size → ℕ
  covered : ∀ w, (scope (index w)).testBit w.val = true ∧ tags w = code (index w)

def passes (scope : ℕ) (hits primal : List ℕ) (cost : ℕ) :=
  decide (cost < 2^16) && (scope &&& GraphPlanes.leMask fullMask hits
    (GradientPacked.plus primal (Caps.constant 16 cost)) == scope)

theorem upper {m : ℕ} (tags : Code → WordCode m) (cells : Classes tags)
    (hits : Fin 16 → List ℕ) (primal : List ℕ) (price : WordCode m → Fin 16 → ℕ)
    (ok : ∀ i a, passes (cells.scope i) (hits a) primal (2 * price (cells.code i) a) = true)
    (w : Code) (a : Fin 16) : value (hits a) w ≤ value primal w + 2 * price (tags w) a := by
  let i := cells.index w
  obtain ⟨here, same⟩ := cells.covered w
  change (cells.scope i).testBit w.val = true at here
  change tags w = cells.code i at same
  obtain ⟨short, checked⟩ := Bool.and_eq_true_iff.mp (ok i a)
  have bound : 2 * price (cells.code i) a < 2^16 := of_decide_eq_true short
  have hit := congrArg (fun z : ℕ => z.testBit w.val) (beq_iff_eq.mp checked)
  simp only [Nat.testBit_and, here, Bool.true_and] at hit
  have le := (GraphPlanes.leMask_bit _ _ (at_fullMask w) _ _).mp hit
  simpa only [read_value, GradientPacked.plus_value, Caps.constant_at _ _ w bound, same] using le

end Levine.RankSeven.CorePriceCells
