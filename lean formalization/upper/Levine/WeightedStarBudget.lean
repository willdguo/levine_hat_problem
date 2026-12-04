import Levine.WeightedStarPrice
import Levine.WeightedStarCount
import Levine.SmallCutWeight

/-! A weighted incidence certificate puts a nonnegative cost on each
edge. Any vertex star whose edge cost and penalty fall short of the
chosen threshold contributes its deficit once at most. -/
namespace Levine.WeightedStarBudget

open Anchor CutSpace FiniteGame GraphReduction QuotientBridge SpaceCensus RankSeven GradientMask
open WeightedStarCount Finset
open private mask_small from Levine.CensusStars
open scoped Classical BigOperators

set_option maxHeartbeats 1800000

private theorem cost_eq (a : Certificate) (m : ℕ) :
    (cost a m : ℤ) = degree a.edges (signBits m) := by
  change (((List.ofFn (fun v : Fin 15 => if m.testBit v.val then a.edges v else 0)).sum : ℕ):ℤ) = _
  rw [List.sum_ofFn,Nat.cast_sum]
  apply sum_congr rfl
  intro v _
  simp only [bits,signBits,cutBits,numbered.symm_apply_apply]
  cases m.testBit v.val <;> simp [indicator]

private def shortfall (a : Certificate) (c : Point → Bit) : ℤ := if c=0 then 0 else
  max 0 ((a.threshold:ℤ) - degree a.edges c - (a.scale:ℤ)*penalty (bits c))

private theorem shortfall_nonneg (a : Certificate) (c : Point → Bit) : 0 ≤ shortfall a c := by
  unfold shortfall
  split; exact le_refl _; exact le_max_left _ _

private theorem shortfall_le (a : Certificate) (m : ℕ) (small : m < 32768) :
    shortfall a (signBits m) ≤ (loss a m : ℤ) := by
  by_cases zero : m=0
  · subst m
    have z : signBits 0=0 := by funext v; simp [signBits,cutBits]
    simp [z,shortfall,loss]
  · by_cases bitsZero : signBits m=0
    · simp [shortfall,bitsZero]
    · rw [shortfall,if_neg bitsZero,loss,if_neg zero]
      have bound := mul_le_mul_of_nonneg_left (SmallCutWeight.sound m small) (Nat.cast_nonneg a.scale)
      have h : (a.threshold:ℤ) - (cost a m + a.scale*(2*SmallCutWeight.weight m) : ℕ) ≤
          ((a.threshold - (cost a m + a.scale*(2*SmallCutWeight.weight m)) : ℕ):ℤ) := by omega
      push_cast at h
      rw [cost_eq] at h
      exact max_le (Nat.cast_nonneg _) (by linarith only [bound,h])

theorem deficit_bound {n : ℕ} (i j : Point → Fin n) (b : Basis)
    (im : LinearMap.range (projected i j) = decode b) (a : Certificate) :
    ∑ c∈stars i j, shortfall a c ≤ (totalLoss a b : ℤ) := by
  let xs := LowStarChart.candidates b
  let read (u : Fin xs.length) := signBits (xs.get u)
  have first := sum_le_sum_of_subset_of_nonneg (f:=shortfall a) (covered i j b im)
    (fun c _ _ => shortfall_nonneg a c)
  have second := sum_image_le_of_nonneg (s:=univ) (g:=read) (f:=shortfall a)
    (fun c _ => shortfall_nonneg a c)
  have each (u : Fin xs.length) : shortfall a (read u) ≤ (loss a (xs.get u) : ℤ) :=
    shortfall_le a _ (mask_small b ((LowStarChart.candidate_iff b _).mp (xs.get_mem u)))
  have last := sum_le_sum (s:=(univ : Finset (Fin xs.length))) (fun u _ => each u)
  have eq : totalLoss a b = ∑ u : Fin xs.length, loss a (xs.get u) := by
    rw [← List.sum_ofFn]
    change (xs.map (loss a)).sum = (List.ofFn (fun u : Fin xs.length => loss a (xs.get u))).sum
    exact congrArg List.sum (List.ofFn_getElem_eq_map xs (loss a)).symm
  rw [eq,Nat.cast_sum]
  exact first.trans (second.trans last)

theorem bound_with_loss {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ s : Fin n → Bool, ∀ v, s (i v) ≠ s (j v))
    (a : Certificate) (L : ℤ) (lossBound : ∑ c∈stars i j, shortfall a c ≤ L) :
    let S := LinearMap.range (cutMap i j)
    (a.threshold:ℤ)*((Module.finrank Bit S:ℤ)+1) ≤
      2*(∑ v, (a.edges v:ℤ)) + (a.scale:ℤ)*((∑ c:S,penalty (bits c.val))-8) + L := by
  classical
  let T := stars i j
  have per (c : Point → Bit) (hc : c∈T) :
      (a.threshold:ℤ) ≤ degree a.edges c + (a.scale:ℤ)*penalty (bits c) + shortfall a c := by
    have nz : c ≠ 0 := (mem_erase.mp hc).1
    rw [shortfall,if_neg nz]
    linarith only [le_max_right 0 ((a.threshold:ℤ)-degree a.edges c-(a.scale:ℤ)*penalty (bits c))]
  have total := sum_le_sum (s:=T) per
  rw [sum_const,nsmul_eq_mul,sum_add_distrib,sum_add_distrib,← mul_sum] at total
  have card : ((Module.finrank Bit (LinearMap.range (cutMap i j)) : ℕ) : ℤ)+1 ≤ T.card := by
    exact_mod_cast stars_card i j distinct odd
  have rankBound := mul_le_mul_of_nonneg_left card (Nat.cast_nonneg a.threshold)
  have deg := handshake i j distinct a.edges
  have sub := stars_cost i j
  dsimp only at sub ⊢
  have penalty : (∑ c∈T, RankSeven.penalty (bits c)) ≤
      (∑ c:LinearMap.range (cutMap i j), RankSeven.penalty (bits c.val))-8 := by linarith only [sub]
  have pen := mul_le_mul_of_nonneg_left penalty (Nat.cast_nonneg a.scale)
  change _ ≤ 2*_ at deg
  dsimp only [T] at total rankBound pen
  linarith only [total,rankBound,deg,lossBound,pen]

theorem bound {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ s : Fin n → Bool, ∀ v, s (i v) ≠ s (j v)) (b : Basis)
    (im : LinearMap.range (projected i j) = decode b) (a : Certificate) :
    let S := LinearMap.range (cutMap i j)
    (a.threshold:ℤ)*((Module.finrank Bit S:ℤ)+1) ≤
      2*(∑ v, (a.edges v:ℤ)) + (a.scale:ℤ)*((∑ c:S,penalty (bits c.val))-8) + totalLoss a b :=
  bound_with_loss i j distinct odd a _ (deficit_bound i j b im a)

end Levine.WeightedStarBudget
