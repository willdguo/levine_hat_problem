import Levine.Physical
import Levine.Orbit
import Mathlib.Algebra.Order.BigOperators.Expect

/-! On the agreement subgroup each selected label can be read from its
class representative. The conditional law is an ordinary product of
fair stack bits. -/

namespace Levine.Triangle

open FiniteGame Anchor Finset
open scoped BigOperators Classical

def agreementGroup {n : ℕ} (rep : Fin n → Fin n) : AddSubgroup (Observations n) where
  carrier := {y | ∀ j, y j = y (rep j)}
  zero_mem' _ := rfl
  add_mem' {x y} hx hy j := by change x j+y j=x (rep j)+y (rep j); rw [hx j, hy j]
  neg_mem' {x} hx j := by change -(x j)= -(x (rep j)); rw [hx j]

def agreementWord {n : ℕ} (rep : Fin n → Fin n) (idem : ∀ j, rep (rep j)=rep j)
    (y : Observations n) : agreementGroup rep :=
  ⟨fun j => y (rep j), fun j => congrArg y (idem j).symm⟩

private abbrev Removed {n : ℕ} (rep : Fin n → Fin n) := {j : Fin n // rep j ≠ j}
private abbrev Kept {n : ℕ} (rep : Fin n → Fin n) := {j : Fin n // rep j = j}

private def agreementEquiv {n : ℕ} (rep : Fin n → Fin n) (idem : ∀ j, rep (rep j)=rep j) :
    agreementGroup rep ≃ (Kept rep → Bit) where
  toFun z k := z.val k.val
  invFun v := ⟨fun j => v ⟨rep j, idem j⟩, fun j => congrArg v (Subtype.ext (idem j).symm)⟩
  left_inv z := by apply Subtype.ext; funext j; exact (z.property j).symm
  right_inv v := by funext k; exact congrArg v (Subtype.ext k.property)

/-- The probability numerator is 2^k, where k is the number of hats
that survived identification. -/
theorem agreement_card {n : ℕ} (rep : Fin n → Fin n) (idem : ∀ j, rep (rep j)=rep j) :
    Fintype.card (agreementGroup rep) = 2^(Fintype.card {j : Fin n // rep j=j}) := by
  rw [Fintype.card_congr (agreementEquiv rep idem), Fintype.card_fun]
  rfl

private def mergeEquiv {n : ℕ} (rep : Fin n → Fin n) (idem : ∀ j, rep (rep j)=rep j) :
    Observations n ≃ agreementGroup rep × (Removed rep → Bit) where
  toFun y := (agreementWord rep idem y, fun r => y r.val)
  invFun z j := if h : rep j=j then z.1.val j else z.2 ⟨j,h⟩
  left_inv y := by
    funext j
    by_cases h : rep j=j <;> simp [h, agreementWord]
  right_inv z := by
    rcases z with ⟨v,t⟩
    apply Prod.ext
    · apply Subtype.ext
      funext j
      change (if h : rep (rep j)=rep j then v.val (rep j) else t ⟨rep j,h⟩) = v.val j
      rw [dif_pos (idem j)]
      exact (v.property j).symm
    · funext j
      exact dif_neg j.property

theorem uniform_agreement {n : ℕ} (rep : Fin n → Fin n) (idem : ∀ j, rep (rep j)=rep j)
    (F : agreementGroup rep → ℝ) :
    (𝔼 y : Observations n, F (agreementWord rep idem y)) = 𝔼 y, F y := by
  trans (𝔼 z : agreementGroup rep × (Removed rep → Bit), F z.1)
  · exact Fintype.expect_equiv (mergeEquiv rep idem) (fun y => F (agreementWord rep idem y))
      (fun z => F z.1) (fun _ => rfl)
  simp only [Fintype.expect_eq_sum_div_card, Fintype.sum_prod_type, Finset.sum_const, card_univ,
    nsmul_eq_mul, ← Finset.mul_sum, Fintype.card_prod, Nat.cast_mul]
  have h : (0:ℝ) < Fintype.card (Removed rep → Bit) := Nat.cast_pos.mpr Fintype.card_pos
  field_simp

private theorem maxScore_congr {n : ℕ} (hn : 0<n) (g h : Strategy n) (y z : Word n)
    (hy : ∀ x, y (g x) = z (h x)) : maxScore hn g y = maxScore hn h z := by
  have eq (i : Fin n) : score g y i=score h z i := by simp [score, hy]
  apply le_antisymm
  · change score g y _ ≤ _
    rw [eq]
    apply score_le_maxScore
  · change score h z _ ≤ _
    rw [← eq]
    apply score_le_maxScore

theorem merged_halfRange {n : ℕ} (hn : 0<n) (g : Strategy n) (rep : Fin n → Fin n)
    (idem : ∀ j, rep (rep j)=rep j) (y : Observations n) :
    halfRange hn (rep ∘ g) y = halfRange hn g (agreementWord rep idem y).val := by
  let b := physicalWord n y
  let c := physicalWord n (agreementWord rep idem y).val
  have e (x : Word n) : b ((rep ∘ g) x) = c (g x) := rfl
  have lo (x : Word n) : FiniteGame.flip b ((rep ∘ g) x) = FiniteGame.flip c (g x) :=
    congrArg Bool.not (e x)
  unfold halfRange
  simp only [minScore_eq_neg_maxScore_flip]
  change ((_ - -maxScore hn (rep ∘ g) (FiniteGame.flip b) : ℤ) : ℝ) / _ =
    ((_ - -maxScore hn g (FiniteGame.flip c) : ℤ) : ℝ) / _
  rw [maxScore_congr hn (rep ∘ g) g b c e,
    maxScore_congr hn (rep ∘ g) g (FiniteGame.flip b) (FiniteGame.flip c) lo]

/-- On the agreement subgroup the conditional mean of the eight
exterior scores equals eight times the best-response value of the
actual compressed game. -/
theorem agreement_exterior {n : ℕ} (hn : 0<n) (g : Strategy n) (rep : Fin n → Fin n)
    (idem : ∀ j, rep (rep j)=rep j) (T : Three →ₗ[Bit] Observations n)
    (fixed : ∀ u, T u ∈ agreementGroup rep) :
    (𝔼 y : agreementGroup rep, exterior (halfRange hn g) T y.val) = 8*bestValue hn (rep ∘ g) := by
  have avg : (𝔼 y : agreementGroup rep, halfRange hn g y.val) = bestValue hn (rep ∘ g) := by
    rw [← uniform_agreement rep idem]
    simp_rw [← merged_halfRange]
    rw [Fintype.expect_eq_sum_div_card, sum_halfRange, observation_count]
    field_simp [ne_of_gt (wordCount_pos n)]
  have h := sum_exterior_coset (halfRange hn g) T (agreementGroup rep) fixed 0
  simp only [zero_add] at h
  rw [← avg]
  simp only [Fintype.expect_eq_sum_div_card]
  rw [h]
  ring

end Levine.Triangle
