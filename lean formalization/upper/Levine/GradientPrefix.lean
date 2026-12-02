import Levine.GradientScreen

/-! For cuts that have not yet been inspected, the unsigned maximum
bounds every signed realization. A prefix of the cut list can already
exclude an orientation as soon as its accumulated losses suffice. -/

namespace Levine.GradientScreen

open Anchor CutSpace FiniteGame Finset QuotientBridge WeightedCuts
open scoped BigOperators Classical

private theorem nonneg_weight (w : Point → ℕ) (v : Point) : 0≤edgeWeight w v :=
  sum_nonneg fun t _ => by split <;> positivity

private theorem edge_bound (c : Bool) (g : ℤ)
    (ok : if c then g=1 ∨ g= -1 else g=0) (a b : Bit) :
    positive g (decide (a≠0)) - positive g (decide (b≠0)) ≤
      indicator (c && decide (a+b≠0)) := by
  cases c
  · simp only [Bool.false_eq_true,if_false] at ok
    subst g
    exact (by decide : ∀ a b : Bit, positive 0 (decide (a≠0))-positive 0 (decide (b≠0)) ≤
      indicator (false && decide (a+b≠0))) a b
  · simp only [if_true] at ok
    rcases ok with rfl|rfl
    · exact (by decide : ∀ a b : Bit, positive 1 (decide (a≠0))-positive 1 (decide (b≠0)) ≤
        indicator (true && decide (a+b≠0))) a b
    · exact (by decide : ∀ a b : Bit, positive (-1) (decide (a≠0))-positive (-1) (decide (b≠0)) ≤
        indicator (true && decide (a+b≠0))) a b

theorem spread_le_unsigned (w : Point → ℕ) (c : Point → Bool) (g : Point → ℤ)
    (valid : correctSupport c g) : spread w g ≤ unsigned w c := by
  obtain ⟨a,_,ha⟩ := exists_mem_eq_sup' univ_nonempty (hits w g)
  obtain ⟨b,_,hb⟩ := exists_mem_eq_inf' univ_nonempty (hits w g)
  rw [spread,ha,hb]
  apply le_trans _ (le_sup' (f:=fun t : Four => ∑ v,edgeWeight w v * indicator (c v && member t v))
    (mem_univ (a+b)))
  simp only [hits,←sum_sub_distrib,←mul_sub]
  apply sum_le_sum
  intro v _
  apply mul_le_mul_of_nonneg_left _ (nonneg_weight w v)
  simpa only [member,dot_add] using edge_bound (c v) (g v) (valid v) (dot a v.val) (dot b v.val)

theorem Basis.cap_le_unsigned {d : ℕ} (B : Basis d) (w : Point → ℕ) (c : Point → Bool) :
    B.cap w c ≤ unsigned w c := by
  unfold Basis.cap
  apply sup'_le
  intro s _
  split
  · exact spread_le_unsigned w c _ ‹_›
  · apply le_trans _ (le_sup' (f:=fun t : Four => ∑ v,edgeWeight w v * indicator (c v && member t v))
      (mem_univ 0))
    apply sum_nonneg
    intro v _
    exact mul_nonneg (nonneg_weight w v) (by cases c v <;> cases member 0 v <;> decide)

/-- Only the cuts in the specified set need the stronger signed test.
The other terms keep the initial unsigned upper bound. Equality at
the threshold suffices for exclusion. -/
theorem rejects_prefix {d n : ℕ} (B : Basis d) (i j : Point → Fin n)
    (basis : B.represents i j) (w : Point → ℕ) (pos : ∃ t,0<w t)
    (tested : Finset (Point → Bit))
    (test : 5*rangeSum (cutMap i j) (fun c =>
      if c∈tested then B.cap w (bits c) else unsigned w (bits c)) ≤
      16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  intro high
  have bound := high_requires_gradient B i j basis f high w pos
  have weak : rangeSum (cutMap i j) (fun c => B.cap w (bits c)) ≤
      rangeSum (cutMap i j) (fun c => if c∈tested then B.cap w (bits c) else unsigned w (bits c)) := by
    unfold QuotientBridge.rangeSum
    apply sum_le_sum
    intro c _
    change B.cap w (bits c.val) ≤ (if c.val∈tested then B.cap w (bits c.val) else unsigned w (bits c.val))
    split
    · exact le_rfl
    · exact B.cap_le_unsigned w _
  omega

end Levine.GradientScreen
