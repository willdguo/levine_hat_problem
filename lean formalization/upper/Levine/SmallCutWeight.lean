import Levine.SmallCutWeightTable

namespace Levine.SmallCutWeight
open Anchor CutSpace QuotientBridge GradientMask RankSeven Finset
open private pop_eq_sum from Levine.QuotientCoding
open private zero_member from Levine.RankSevenDistance
open scoped BigOperators
private theorem hits_mask (m : ℕ) (a : Fin 16) :
    hits (bits (signBits m)) (pointOfNat a.val) = Quotient.pop15 (m &&& Quotient.simplexMask a.val) := by
  unfold hits Quotient.pop15
  rw [← numbered.sum_comp, pop_eq_sum]
  apply sum_congr rfl
  intro j _
  rw [Nat.testBit_and,simplex_bit]
  simp only [bits,signBits,cutBits,numbered.symm_apply_apply]
  cases m.testBit j.val <;> simp

theorem sound (m : ℕ) (small : m < 32768) : 2 * (weight m : ℤ) ≤ penalty (bits (signBits m)) := by
  have tested := table m (Nat.zero_le _) small
  simp only [test, Bool.or_eq_true] at tested
  rcases tested with zero | tests
  · rw [beq_iff_eq.mp zero]; simpa using penalty_nonneg (bits (signBits m))
  · obtain ⟨t,_,ht⟩ := exists_mem_eq_sup' univ_nonempty (hits (bits (signBits m)))
    obtain ⟨a,ha⟩ := (by decide : ∀ u : Four, ∃ a : Fin 16, pointOfNat a.val=u) t
    have bound := of_decide_eq_true (List.all_eq_true.mp tests a (List.mem_finRange a))
    have num : hits (bits (signBits m)) (pointOfNat a.val) + (weight m : ℤ) ≤ 4 := by
      rw [hits_mask]; exact_mod_cast bound
    have base := inf'_le (distance (bits (signBits m))) (mem_univ (0:Four))
    change leader _ ≤ distance _ 0 at base
    rw [show distance (bits (signBits m)) 0 = size (bits (signBits m)) by
      simp [distance,size,zero_member]] at base
    change maxHits _ = hits _ t at ht
    rw [ha] at num
    unfold penalty
    linarith

end Levine.SmallCutWeight
