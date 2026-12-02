import Levine.FiveHatJointBlocks

/-! Each unaligned pair reduces to one of 21 six-coordinate score
tables. Both the change of physical coordinates and the image of
every allowed pair of decoded frequencies are verified below. -/

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

theorem physical_bijective (k : Case) : Function.Bijective (physicalIndex k) := (case_facts k).1

theorem frequency_list (k : Case) (r u : Label) (h : (pair k).sameOld r u) :
    ∃ b, u = secondLabel k r b := by
  rcases (case_facts k).2.1 r u h with h' | h'
  · exact ⟨false,h'⟩
  · exact ⟨true,h'⟩

theorem reduction (k : Case) (r : Label) (u : Bool) (j : Vertex) (hk : retained k = false) :
    (pair k).coeff (cuts k) r (secondLabel k r u) (physicalIndex k j) =
      if reversed k then -modelCoeff (model k) (row k r u) j else modelCoeff (model k) (row k r u) j := by
  rw [coeff_eq_fast]
  exact (case_facts k).2.2.1 r u j hk

theorem arity (k : Case) (hk : retained k = false) : count (cuts k) = modelCount (model k) :=
  (case_facts k).2.2.2 hk

theorem model_total (k : Model) : 5 * (∑ x, modelCap k x) < 64 * 16 * modelCount k :=
  (model_support k).2.2

private def xorEquiv (b : Bool) : Bool ≃ Bool where
  toFun x := x.xor b
  invFun x := x.xor b
  left_inv x := by cases b <;> cases x <;> rfl
  right_inv x := by cases b <;> cases x <;> rfl

noncomputable def transform (k : Case) : FiniteGame.Word 6 ≃ FiniteGame.Word 6 :=
  ((Equiv.ofBijective (physicalIndex k) (physical_bijective k)).symm).arrowCongr (xorEquiv (reversed k))

private theorem transformed_bit (k : Case) (x : FiniteGame.Word 6) (j : Vertex) :
    (sixCode (transform k x)).val.testBit j.val = (x (physicalIndex k j)).xor (reversed k) :=
  congrFun (sixCode.symm_apply_apply (transform k x)) j

/-- This comparison uses the same three-bit frequency for both
charts, with arbitrary values for their fourth bits. -/
theorem selected_le (k : Case) (hk : retained k = false) (x : FiniteGame.Word 6) (r u : Label)
    (h : (pair k).sameOld r u) :
    (pair k).selected (cuts k) x r u ≤ modelCap (model k) (sixCode (transform k x)) := by
  obtain ⟨b,rfl⟩ := frequency_list k r u h
  apply le_trans _ ((model_support (model k)).2.1 (row k r b) (sixCode (transform k x)))
  apply le_of_eq
  rw [Pair.selected_linear, ← (Equiv.ofBijective (physicalIndex k) (physical_bijective k)).sum_comp
    (fun j => (pair k).coeff (cuts k) r (secondLabel k r b) j * indicator (x j))]
  change (∑ j, (pair k).coeff (cuts k) r (secondLabel k r b) (physicalIndex k j) * _) = _
  simp only [reduction k r b _ hk, rowValue, transformed_bit]
  cases he : reversed k
  · simp
  · have neg (t : Bool) : indicator (t.xor true) = 1 - indicator t := by cases t <;> decide
    simp only [↓reduceIte, neg, mul_sub, mul_one, neg_mul, Finset.sum_neg_distrib,
      Finset.sum_sub_distrib, (model_support (model k)).1, zero_sub]
    rfl

end Levine.FiveHats.Joint.Checked
