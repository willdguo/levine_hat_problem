import Levine.WeightedStarBudget
import Levine.WeightedStarArchiveCheck
import Levine.FullCutCharts

/-! A high graph in any selected row would need cut rank at least three
above its quotient rank. The two stored incidence certificates rule out
the only two ranks left. -/
namespace Levine.WeightedStarTests
open SpaceCensus WeightedStarData
open private lookupCost lookup_eq from Levine.RankFiveMass

theorem verified {r k : ℕ} (rk : Archive.rankTest r k = true)
    (sel : selected r k = true) (ok : test r k = true) :
    (lower r : ℤ) ≤ mass (decode (Archive.basis r k)) ∧
    WeightedStarBudget.pays (first r k) (Archive.basis r k) (r+3) 16 = true ∧
    WeightedStarBudget.pays (second r k) (Archive.basis r k) (r+4) 32 = true := by
  simp only [test,sel,Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨num,one⟩,two⟩ := ok
  rw [lookup_eq,← Packed.cost_value] at num
  refine ⟨?_,one,two⟩
  rw [PhysicalLeaderMass.packed_mass rk]
  exact_mod_cast num

end Levine.WeightedStarTests

namespace Levine.WeightedStarCharts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven PhysicalChartRanks WeightedStarBudget Finset
open scoped BigOperators Classical
set_option maxHeartbeats 1800000

private theorem sum_eq (a : Certificate) : (edgeSum a : ℤ) = ∑ i, (a.edges i : ℤ) := by
  rw [edgeSum, ← List.ofFn_eq_map, List.sum_ofFn, Nat.cast_sum]

private theorem paid {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ s : Fin n → Bool, ∀ v, s (i v) ≠ s (j v)) (b : Basis)
    (im : LinearMap.range (projected i j) = decode b) (a : Certificate) (need : ℕ) (hn : 8≤need)
    (ok : pays a b (Module.finrank Bit (LinearMap.range (cutMap i j))) need = true) :
    let S := LinearMap.range (cutMap i j)
    (need:ℤ) ≤ ∑ c:S, penalty (bits c.val) := by
  let p := Module.finrank Bit (LinearMap.range (cutMap i j))
  have h := WeightedStarBudget.bound i j distinct odd b im a
  dsimp only at h ⊢
  rw [← sum_eq] at h
  by_cases free : a.scale=0
  · have cert : 2*edgeSum a + totalLoss a b < a.threshold*(p+1) := by
      simpa only [pays,free,if_pos,decide_eq_true_eq] using ok
    have real : 2*(edgeSum a:ℤ) + totalLoss a b < (a.threshold:ℤ)*((p:ℤ)+1) := by exact_mod_cast cert
    rw [free,Nat.cast_zero,zero_mul,add_zero] at h
    exact False.elim ((not_lt_of_ge h) real)
  · have cert : 2*edgeSum a + totalLoss a b + a.scale*(need-8) ≤ a.threshold*(p+1) := by
      simpa only [pays,if_neg free,decide_eq_true_eq] using ok
    have real : 2*(edgeSum a:ℤ)+totalLoss a b+(a.scale:ℤ)*((need:ℤ)-8) ≤
        (a.threshold:ℤ)*((p:ℤ)+1) := by
      have hcast := (Int.ofNat_le.mpr cert)
      simpa only [Nat.cast_add,Nat.cast_mul,Nat.cast_sub hn,Nat.cast_ofNat,Nat.cast_one] using hcast
    have pos : 0 < (a.scale:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero free
    apply le_of_not_gt
    intro bad
    have bad' := mul_lt_mul_of_pos_left (sub_lt_sub_right bad 8) pos
    linarith only [real, h, bad']

private theorem combine {A : Type*} (f : A → ℤ) (a b : Fintype A) (C m M F N : ℤ)
    (lo : C ≤ ∑ x∈@univ A a, f x)
    (hi : 2*(F*m+∑ x∈@univ A b,f x) < 7*N)
    (hm : M ≤ m) (hf : 0≤F) (num : 7*N ≤ 2*(F*M+C)) : False := by
  cases Subsingleton.elim a b
  linarith only [lo,hi,num,mul_le_mul_of_nonneg_left hm hf]

theorem checked_of_test {r : ℕ} (hr : r=3 ∨ r=4) (k : Fin (Archive.count r))
    (selected : WeightedStarData.selected r k.val=true) (test : WeightedStarTests.test r k.val=true) : Checked (Archive.basis r k.val) := by
  intro n i j distinct odd im f high
  exfalso
  let W := decode (Archive.basis r k.val)
  let S := LinearMap.range (cutMap i j)
  let p := Module.finrank Bit S
  have rk : Archive.rankTest r k.val=true := by
    rcases hr with rfl | rfl
    · exact Archive.dims3 k.val (Nat.zero_le _) k.isLt
    · exact Archive.dims4 k.val (Nat.zero_le _) k.isLt
  obtain ⟨massMin,half,full⟩ := WeightedStarTests.verified rk selected test
  have rank := Archive.dim_of_rank rk
  have dim : r≤p ∧ p≤r+4 := PhysicalLeaderMass.cut_dimension i j im rank
  let L (r p : ℕ) : ℤ := if p=r+3 then 16 else if p=r+4 then 32 else 8+max 0 (8*((p:ℤ)+1)-60)
  have lo : L r p ≤ ∑ c:S, penalty (bits c.val) := by
    unfold L
    split
    next h => exact paid i j distinct odd _ im _ 16 (by decide) (h ▸ half)
    next =>
      split
      next h => exact paid i j distinct odd _ im _ 32 (by decide) (h ▸ full)
      next => exact star_penalty i j distinct odd
  have up := strict_cost i j f (FullCutCharts.high_total high)
  dsimp only at up
  rw [im,rank] at up
  change 2*(((2^(p-r):ℕ):ℤ)*mass W + _) < 7*((2^p:ℕ):ℤ) at up
  have t : ∀ a c : Fin 9, (a.val=3 ∨ a.val=4) → a.val≤c.val → c.val≤a.val+4 →
      7*((2^c.val:ℕ):ℤ) ≤ 2*(((2^(c.val-a.val):ℕ):ℤ)*(WeightedStarTests.lower a.val:ℤ)+L a.val c.val) := by decide
  have num := t ⟨r,by omega⟩ ⟨p,by omega⟩ hr dim.1 dim.2
  exact combine (fun c:S => penalty (bits c.val)) _ _ _ _ _ _ _ lo up massMin (by positivity) num

end Levine.WeightedStarCharts
