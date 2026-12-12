import Levine.RankSevenSpectrum
import Levine.WeightedCuts

/-! A price may use signs on a subset of the edges. If every frequency
loses at least one active edge in an exterior, its unsigned score can be
reduced by twice the least weight of such an edge. The obstruction may
depend on the cut and the exterior. The estimate on the sum uses the
whole physical cut space and allows an arbitrary decoder. -/
namespace Levine.SignedCorePrice

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus Finset
open WeightedCuts RankSeven RankSeven.Ambient
open scoped BigOperators Classical

def raw (w : Point → ℕ) (c : Point → Bool) (t : Four) : ℤ :=
  ∑ v, edgeWeight w v * indicator (c v && member t v)

variable {n r k : ℕ} {i j : Point → Fin n}

/-- The witnessing edge may vary with the two frequencies. -/
def Obstruction (i j : Point → Fin n) (w : Point → ℕ) (unit : ℤ)
    (x : Word n) (a t : Four) : Prop :=
  ∃ v : Point, active i j x v = true ∧ member t v = true ∧
    x (i v) = member a v ∧ unit ≤ edgeWeight w v

theorem local_bound (w : Point → ℕ) (unit : ℤ) (x : Word n) (a b : Four)
    (flag : Bool) (lost : flag = true → Obstruction i j w unit x a (a+b)) :
    hitsAt w i j x a - hitsAt w i j x b ≤
      raw w (active i j x) (a+b) - if flag then 2*unit else 0 := by
  let loss (v : Point) := edgeWeight w v * (positiveHit (x (i v)) (x (j v)) (member a v) -
    positiveHit (x (i v)) (x (j v)) (member b v))
  let hit (v : Point) := edgeWeight w v * indicator (active i j x v && member (a+b) v)
  have weight (v : Point) : 0 ≤ edgeWeight w v := sum_nonneg fun _ _ => by split <;> positivity
  have plain (p q : Bool) (s t : Bit) :
      positiveHit p q (decide (s≠0)) - positiveHit p q (decide (t≠0)) ≤
        indicator ((p != q) && decide (s+t≠0)) := by revert p q s t; decide
  have weak (v : Point) : loss v ≤ hit v := by
    apply mul_le_mul_of_nonneg_left _ (weight v)
    simpa only [member, dot_add, active] using
      plain (x (i v)) (x (j v)) (dot a v.val) (dot b v.val)
  simp only [hitsAt, ← sum_sub_distrib, ← mul_sub]
  change (∑ v, loss v) ≤ (∑ v, hit v) - _
  cases flag with
  | false => simpa using (sum_le_sum (s:=univ) (fun v _ => weak v))
  | true =>
    obtain ⟨v,hv,ht,ha,hu⟩ := lost rfl
    have diff : member a v ≠ member b v := by
      have h : ∀ s t : Bit, decide (s+t≠0) = true → decide (s≠0) ≠ decide (t≠0) := by decide
      simp only [member, dot_add] at ht ⊢
      exact h _ _ ht
    have one : hit v = edgeWeight w v := by simp [hit,hv,ht,indicator]
    have neg : loss v = -edgeWeight w v := by
      have h : ∀ p q u t : Bool, (p != q) = true → p = u → u ≠ t →
          positiveHit p q u - positiveHit p q t = -1 := by decide
      simp only [loss, h _ _ _ _ hv ha diff, mul_neg, mul_one]
    have bound (u : Point) : loss u ≤ hit u - if u = v then 2*unit else 0 := by
      by_cases e : u = v
      · subst u
        rw [neg, one, if_pos rfl]
        omega
      · simpa [e] using weak u
    simpa only [sum_sub_distrib, sum_ite_eq', mem_univ, if_true] using
      (sum_le_sum (s:=univ) (fun u _ => bound u))

/-- Transfer a signed upper price on the chart to the original hats. -/
theorem excludes (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (w : Point → ℕ) (pos : ∃ t, 0 < w t) (cap : (Point → Bool) → ℤ)
    (upper : ∀ x a b, hitsAt w i j x a - hitsAt w i j x b ≤ cap (active i j x))
    (total : 0 ≤ ∑ x : physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)),
      (16 * (∑ t, (w t : ℤ)) - 5 * cap (bits (packed r k x.val))))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro high
  have h := cut_space_screen w pos i j f high cap upper
  let S := LinearMap.range (cutMap i j)
  let e := (Spectrum.charts i j image rank).toEquiv
  have sum : (∑ x : physicalSpace (r:=r) (k:=k) S, cap (bits (packed r k x.val))) =
      QuotientBridge.rangeSum (cutMap i j) (fun c => cap (bits c)) := by
    have align (a b : Fintype S) :
        (∑ c ∈ @Finset.univ S a, cap (bits c.val)) =
        ∑ c ∈ @Finset.univ S b, cap (bits c.val) := by
      cases Subsingleton.elim a b
      rfl
    exact (Equiv.sum_comp e (fun x => cap (bits x.val))).trans (align _ _)
  rw [sum_sub_distrib, sum_const, card_univ, nsmul_eq_mul, ← Finset.mul_sum, sum,
    ← Nat.card_eq_fintype_card, Nat.card_congr e] at total
  exact (not_le.mpr h) (by linarith only [total])

end Levine.SignedCorePrice
