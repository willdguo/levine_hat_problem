import Levine.LocalStarTest
import Levine.MiddleRankCosts
import Levine.MarkedMaskBudget

/-! A vertex deficit only needs to be charged on the physical cut space.
A mark, a short-cut sum, or a vertex inequality can therefore depend on the
chosen normal equations. Every bound still applies to all ambient decoders. -/
namespace Levine.LocalStarPrice
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven PhysicalCutMasks
open Finset
open scoped Classical BigOperators
open private shortfall shortfall_nonneg shortfall_le from Levine.WeightedStarBudget
open private sum_eq from Levine.WeightedStarCriteria
open private total_members from Levine.PhysicalCutMaskBatch

open private bounded from Levine.MarkedMaskBudget

theorem bounded_value (z : Price) (hv : rawValid z=true) (c : ℕ) : |value z c| ≤ 4096 := by
  cases z with
  | marked e => exact (bounded e c).trans (by decide)
  | short =>
    have v : SmallCutWeight.weight c ≤ 4 := by
      unfold SmallCutWeight.weight
      split_ifs <;> decide
    rw [value, abs_of_nonneg (by positivity)]
    omega
  | star a =>
    have upper : a.threshold ≤ 4096 := of_decide_eq_true hv
    have loss : WeightedStarBudget.loss a c ≤ a.threshold := by
      unfold WeightedStarBudget.loss
      split <;> omega
    rw [value, abs_neg, abs_of_nonneg (Nat.cast_nonneg _)]
    omega

theorem small_adjusted {r : ℕ} {p q : ℕ} (z : Price) (hv : valid p q z = true)
    (field : Cells r → ℕ) (x : Cells r) : |adjusted p q z field x| ≤ 8192 := by
  have param := Bool.and_eq_true_iff.mp hv
  have cap := of_decide_eq_true param.1
  have first := bounded_value z param.2 (field x)
  have second : |(if x=0 then fee p q z else 0)| ≤ 4096 := by
    split <;> simp_all
  exact (abs_sub _ _).trans (by linarith only [first, second])

private theorem total_adjusted {r m : ℕ} (inside : m.testBit 0 = true)
    (p q : ℕ) (z : Price) (field : Cells r → ℕ) :
    total m (adjusted p q z field) = total m (fun x => value z (field x)) - fee p q z := by
  have single : ∀ x : Cells r, (if x = 0 then fee p q z else 0) * switch m x.val =
      if x = 0 then fee p q z else 0 := by
    intro x
    by_cases h : x=0
    · subst x
      simp [switch, inside]
    · simp [h]
  simp only [total, adjusted, sub_mul, sum_sub_distrib, single, sum_ite_eq', mem_univ, if_true]

private theorem across {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (f : (Point → Bit) → ℤ) :
    total m (fun x : Cells r => f (Ambient.packed r k (GraphicMinor.Codes.vector x))) =
      ∑ y : LinearMap.range (cutMap i j), f y.val := by
  rw [total_members]
  exact Equiv.sum_comp (cuts h image rank) (fun y => f y.val)

private theorem localLoss {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (field x)=Ambient.packed r k (GraphicMinor.Codes.vector x))
    (small : ∀ x, field x < 32768) (a : WeightedStarBudget.Certificate) :
    ∑ c∈stars i j, shortfall a c ≤ total m (fun x => (WeightedStarBudget.loss a (field x):ℤ)) := by
  let S := LinearMap.range (cutMap i j)
  let all := univ.filter (fun c : Point → Bit => c ∈ S)
  have sub : stars i j ⊆ all := fun c hc => mem_filter.mpr ⟨mem_univ _, star_in_range i j hc⟩
  have first := sum_le_sum_of_subset_of_nonneg (f:=shortfall a) sub (fun c _ _ => shortfall_nonneg a c)
  have eq : (∑ c∈all, shortfall a c) = ∑ y : S, shortfall a y.val :=
    sum_subtype all (fun c => by simp [all, S]) _
  rw [eq, ← across h image rank (shortfall a)] at first
  rw [total_members] at first ⊢
  apply first.trans
  apply sum_le_sum
  intro x _
  rw [← read]
  exact shortfall_le a _ (small _)

/-- Feasible local prices bound the total penalty, or rule out a high
decoder directly by a marked-edge inequality. -/
theorem sound {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (nonloop : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (field x)=Ambient.packed r k (GraphicMinor.Codes.vector x))
    (small : ∀ x, field x < 32768) (allWords : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (p q : ℕ) (dim : Module.finrank Bit (LinearMap.range (cutMap i j))=p)
    (qmin : 10≤q) (qeven : q%2=0) (inside : m.testBit 0=true) (z : Price)
    (paid : 0 ≤ total m (adjusted p q z field)) (f : Word n → Four →ₗ[Bit] Bit)
    (high : GraphRelabel.High i j f) :
    (q:ℤ) ≤ ∑ y : LinearMap.range (cutMap i j), penalty (bits y.val) := by
  rw [total_adjusted inside] at paid
  cases z with
  | marked e =>
    have got : 0 ≤ total m (fun x => MarkedMaskBudget.digit e (field x)) := by
      simpa only [fee, sub_zero] using paid
    exact (MarkedMaskBudget.rejects rep image rank allWords field read small e got f high).elim
  | short =>
    rw [← across rep image rank (fun c => penalty (bits c)), total_members]
    rw [total_members] at paid
    refine le_trans (sub_nonneg.mp paid) (sum_le_sum fun x _ => ?_)
    rw [← read]
    exact SmallCutWeight.sound _ (small _)
  | star a =>
    let T := ∑ y : LinearMap.range (cutMap i j), penalty (bits y.val)
    have bound := WeightedStarBudget.bound_with_loss i j nonloop odd a _ (localLoss rep image rank field read small a)
    dsimp only at bound
    rw [dim, ← sum_eq] at bound
    have even : Even T := Finset.even_sum _ (fun y _ => MiddleRankCosts.penalty_even (bits y.val))
    obtain ⟨t, ht⟩ := even
    have neg : total m (fun x => value (.star a) (field x)) =
        -total m (fun x => (WeightedStarBudget.loss a (field x):ℤ)) := by
      simp only [total, value, neg_mul, sum_neg_distrib]
    rw [neg, fee] at paid
    by_contra! fails
    change T < (q:ℤ) at fails
    have smaller : T ≤ (q:ℤ)-2 := by omega
    have mul := mul_le_mul_of_nonneg_left (sub_le_sub_right smaller 8) (Nat.cast_nonneg a.scale : 0 ≤ (a.scale:ℤ))
    change _ ≤ _ + (a.scale:ℤ)*(T-8) + _ at bound
    linarith only [mul, paid, bound]

end Levine.LocalStarPrice
