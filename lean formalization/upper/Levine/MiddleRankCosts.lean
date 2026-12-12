import Levine.MiddleRankTest
import Levine.SmallCutCriteria
import Levine.WeightedStarCriteria

/-! Different physical ranks over one quotient may use different bounds for their
total distance penalty. In full rank and codimension one we can sum contributions
of particular short cuts. At any rank we can instead use a weighted incidence
inequality for the vertex stars. -/

namespace Levine.MiddleRankCosts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks RankSeven
open scoped BigOperators Classical
open private lookupCost lookup_eq from Levine.RankFiveMass
open private paid combine sum_eq from Levine.WeightedStarCriteria

private theorem lookup_correct (b : Basis) (w : Code) : lookup b w = lookupCost b w := by
  induction b generalizing w with
  | nil => rfl
  | cons a b ih => simp only [lookup,lookupCost,ih]

private theorem numeric {r m p c : ℕ} (h : enough r m p c = true) :
    7*((2^p:ℕ):ℤ) ≤ 2*(((2^(p-r):ℕ):ℤ)*(m:ℤ)+(c:ℤ)) := by
  have bound : 7 * 2^p ≤ 2 * (2^(p-r) * m + c) := of_decide_eq_true h
  exact_mod_cast bound

/-- All simplex words have even weight, hence the distance to a simplex
word has the parity of the original word. This also holds at the minimizer
in the definition of the coset leader. -/
theorem penalty_even (c : Point → Bool) : Even (penalty c) := by
  obtain ⟨t, _, ht⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty (distance c)
  have hbool : ∀ u v : Bool, indicator (u != v) =
      indicator u + indicator v - 2 * indicator (u && v) := by decide
  have hd : distance c t = size c + (∑ v, indicator (member t v)) - 2 * hits c t := by
    simp only [distance, size, hits, hbool, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.mul_sum]
  have card : ∀ u : Four, (∑ v, indicator (member u v)) = (if u = 0 then 0 else 8) := by decide
  change leader c = distance c t at ht
  rw [penalty, ht, hd, card]
  by_cases zero : t = 0
  · rw [if_pos zero]
    exact ⟨4 - maxHits c + hits c t, by ring⟩
  · rw [if_neg zero]
    exact ⟨hits c t - maxHits c, by ring⟩

private theorem rounded {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ s : Fin n → Bool, ∀ v, s (i v) ≠ s (j v)) (b : Basis)
    (im : LinearMap.range (projected i j) = decode b) (a : WeightedStarBudget.Certificate)
    (q : ℕ) (ok : roundedPays b (Module.finrank Bit (LinearMap.range (cutMap i j))) q a = true) :
    (q : ℤ) ≤ ∑ c : LinearMap.range (cutMap i j), penalty (bits c.val) := by
  let p := Module.finrank Bit (LinearMap.range (cutMap i j))
  obtain ⟨minQ, parity, num⟩ := of_decide_eq_true ok
  have numZ := Int.ofNat_lt.mpr num
  push_cast [Nat.cast_sub minQ] at numZ
  have bound := WeightedStarBudget.bound i j distinct odd b im a
  dsimp only at bound
  rw [← sum_eq] at bound
  let T := ∑ c : LinearMap.range (cutMap i j), penalty (bits c.val)
  have even : Even T := Finset.even_sum (fun c : LinearMap.range (cutMap i j) => penalty (bits c.val))
    (fun c _ => penalty_even (bits c.val))
  obtain ⟨t, ht⟩ := even
  by_contra! fails
  change T < (q : ℤ) at fails
  have maxT : T ≤ (q : ℤ)-2 := by omega
  have mul := mul_le_mul_of_nonneg_left (sub_le_sub_right maxT 8) (Nat.cast_nonneg a.scale : 0 ≤ (a.scale:ℤ))
  change _ ≤ _ + (a.scale:ℤ)*(T-8) + _ at bound
  linarith only [numZ, bound, mul]

theorem checked {r k : ℕ} (rk : Archive.rankTest r k = true) (a : Receipt)
    (pass : test r k a = true) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  exfalso
  let W := decode (Archive.basis r k)
  let S := LinearMap.range (cutMap i j)
  let p := Module.finrank Bit S
  have rank := Archive.dim_of_rank rk
  have dim : r ≤ p ∧ p ≤ r+4 := PhysicalLeaderMass.cut_dimension i j image rank
  simp only [test, Bool.and_eq_true, decide_eq_true_eq] at pass
  obtain ⟨⟨massTest, cutTest⟩, rankTests⟩ := pass
  rw [lookup_correct, lookup_eq, ← Packed.cost_value] at massTest
  have lower : (a.massBound : ℤ) ≤ mass W := by
    change (a.massBound : ℤ) ≤ mass (decode (Archive.basis r k))
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast massTest
  have large := strict_cost i j f (FullCutCharts.high_total high)
  dsimp only at large
  rw [image, rank] at large
  change 2*(((2^(p-r):ℕ):ℤ)*mass W + _) < 7*((2^p:ℕ):ℤ) at large
  have finish (c : ℕ) (num : enough r a.massBound p c = true)
      (credit : (c : ℤ) ≤ ∑ y : S, penalty (bits y.val)) : False :=
    combine (fun y : S => penalty (bits y.val)) _ _ _ _ _ _ _
      credit large lower (by positivity) (numeric num)
  have tested := List.all_eq_true.mp rankTests (p-r) (List.mem_range.mpr (by omega))
  rw [show r+(p-r) = p by omega] at tested
  simp only [rankTest, Bool.or_eq_true] at tested
  rcases tested with (base | cuts) | star
  · apply finish _ base
    have h := star_penalty i j distinct odd
    change 8+max 0 (8*((p:ℤ)+1)-60) ≤ _ at h
    have cast : ((basic p : ℕ):ℤ) = 8+max 0 (8*((p:ℤ)+1)-60) := by
      unfold basic
      omega
    simpa only [cast] using h
  · apply finish _ cuts
    by_cases big : r+3 ≤ p
    · have bounds := SmallCutBound.sound i j image a.cuts a.half a.full cutTest big
      by_cases full : p = r+4
      · simpa only [fromCuts, if_pos full, Nat.cast_mul, Nat.cast_ofNat] using bounds.2 full
      · have half : p = r+3 := by omega
        simpa only [fromCuts, if_neg full, if_pos half, Nat.cast_mul, Nat.cast_ofNat] using bounds.1
    · have one : p ≠ r+4 := by omega
      have two : p ≠ r+3 := by omega
      simp only [fromCuts, if_neg one, if_neg two, Nat.cast_zero]
      exact Finset.sum_nonneg (fun y _ => penalty_nonneg _)
  · obtain ⟨s, _, hs⟩ := List.any_eq_true.mp star
    simp only [starPays, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hs
    obtain ⟨⟨⟨_, minimum⟩, num⟩, rec⟩ := hs
    apply finish _ num
    rcases Bool.or_eq_true_iff.mp rec with base | improved
    · exact paid i j distinct odd _ image s.certificate s.credit minimum base
    · exact rounded i j distinct odd _ image s.certificate s.credit improved

end Levine.MiddleRankCosts
