import Levine.FiveHatThirdJointData

/-! Verify each old-frequency fiber, coefficient transformation, and
the two repeated reference cells when the placement is retained. -/

namespace Levine.FiveHats.Third.Mixed.Checked

open FiniteGame Finset
open Joint (Vertex Six count sixCode indicator)
open Distinct (Label)
open scoped BigOperators

def Facts (k : Case) : Prop :=
  Function.Bijective (physicalIndex k) ∧
  (∀ r u, (pair k).sameOld r u → u = secondLabel k r false ∨ u = secondLabel k r true) ∧
  (retained k = false → ∀ r u j, fastCoeff k r (secondLabel k r u) (physicalIndex k j) =
    if reversed k then -modelCoeff (model k) (row k r u) j else modelCoeff (model k) (row k r u) j) ∧
  (retained k = false → count (cuts k) = modelCount (model k))

instance (k : Case) : Decidable (Facts k) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def Alignment (k : Case) : Prop := retained k=true → (pair k).fresh=false ∧
  (pair k).left.sharedKey=(pair k).right.sharedKey ∧ ∃ swap : Bool, ∀ (x : Six) (b : Bool),
  (pair k).left.inCell false (sixCode.symm x) b ↔
  (pair k).right.inCell (pair k).fresh (sixCode.symm x) (b.xor swap)
instance (k : Case) : Decidable (Alignment k) := inferInstanceAs (Decidable (_ → _ ∧ _ ∧ _))

def rowValue (k : Model) (r : Row) (x : Six) : ℤ :=
  ∑ i : Vertex, modelCoeff k r i * indicator (x.val.testBit i.val)

def Support (k : Model) : Prop :=
  (∀ r, (∑ i,modelCoeff k r i)=0) ∧ (∀ r x, rowValue k r x ≤ modelCap k x) ∧
    5*(∑ x,modelCap k x)<64*16*modelCount k
instance (k : Model) : Decidable (Support k) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def index (b : Fin 14) (i : Fin 16) : Case := ⟨16*b.val+i.val,by omega⟩

structure Checks : Prop where
  localRow : ∀ s t, LocalRow s t
  inverse : ∀ d, InverseRow d
  cases : ∀ k, Facts k
  support : ∀ m, Support m
  align : ∀ k, Alignment k

theorem Checks.aligned {k : Case} (C : Checks) (hk : retained k=true) : (pair k).Aligned := by
  obtain ⟨f,eq,both,h⟩ := C.align k hk
  exact ⟨f,eq,both,fun w b => by simpa using h (sixCode w) b⟩

theorem Checks.freq (c : Checks) (k : Case) (r u : Label) (h : (pair k).sameOld r u) :
    ∃ b, u = secondLabel k r b := by
  rcases (c.cases k).2.1 r u h with h'|h'
  · exact ⟨false,h'⟩
  · exact ⟨true,h'⟩

theorem Checks.reduction (c : Checks) (k : Case) (r : Label) (u : Bool) (j : Vertex) (hk : retained k=false) :
    (pair k).coeff (cuts k) r (secondLabel k r u) (physicalIndex k j) =
      if reversed k then -modelCoeff (model k) (row k r u) j else modelCoeff (model k) (row k r u) j := by
  rw [coeff_eq_fast c.localRow c.inverse]
  exact (c.cases k).2.2.1 hk r u j

private def xorEquiv (b : Bool) : Bool ≃ Bool where
  toFun x := x.xor b
  invFun x := x.xor b
  left_inv x := by cases b <;> cases x <;> rfl
  right_inv x := by cases b <;> cases x <;> rfl

noncomputable def Checks.transform (C : Checks) (k : Case) : Word 6 ≃ Word 6 :=
  ((Equiv.ofBijective (physicalIndex k) (C.cases k).1).symm).arrowCongr (xorEquiv (reversed k))

private theorem transformed_bit (C : Checks) (k : Case) (x : Word 6) (j : Vertex) :
    (sixCode (C.transform k x)).val.testBit j.val = (x (physicalIndex k j)).xor (reversed k) :=
  congrFun (sixCode.symm_apply_apply (C.transform k x)) j

theorem Checks.selected_le (C : Checks) (k : Case) (hk : retained k=false) (x : Word 6) (r u : Label)
    (h : (pair k).sameOld r u) :
    (pair k).selected (cuts k) x r u ≤ modelCap (model k) (sixCode (C.transform k x)) := by
  obtain ⟨b,rfl⟩ := C.freq k r u h
  apply le_trans _ ((C.support (model k)).2.1 (row k r b) (sixCode (C.transform k x)))
  apply le_of_eq
  rw [Mixed.Pair.selected_linear, ← (Equiv.ofBijective (physicalIndex k) (C.cases k).1).sum_comp
    (fun j => (pair k).coeff (cuts k) r (secondLabel k r b) j * indicator (x j))]
  change (∑ j, (pair k).coeff (cuts k) r (secondLabel k r b) (physicalIndex k j) * _) = _
  simp only [C.reduction k r b _ hk,rowValue,transformed_bit]
  by_cases he : reversed k = true
  · have neg (t : Bool) : indicator (t.xor true) = 1-indicator t := by cases t <;> decide
    simp only [he,↓reduceIte,neg,mul_sub,mul_one,neg_mul,Finset.sum_neg_distrib,Finset.sum_sub_distrib,
      (C.support (model k)).1,zero_sub]
    rfl
  · simp [Bool.eq_false_of_not_eq_true he]

end Levine.FiveHats.Third.Mixed.Checked
