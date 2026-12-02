import Levine.FiveHatJointData

/-! Verification predicates for the 400 pairs of charts and the 21 distinct exterior support tables. -/

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

def facts (k : Case) : Prop :=
  Function.Bijective (physicalIndex k) ∧
  (∀ r u, (pair k).sameOld r u → u = secondLabel k r false ∨ u = secondLabel k r true) ∧
  (∀ r u j, retained k = false → fastCoeff k r (secondLabel k r u) (physicalIndex k j) =
    if reversed k then -modelCoeff (model k) (row k r u) j else modelCoeff (model k) (row k r u) j) ∧
  (retained k = false → count (cuts k) = modelCount (model k))

instance (k : Case) : Decidable (facts k) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def index (b : Fin 40) (i : Fin 10) : Case := ⟨10*b.val+i.val, by omega⟩
def block (b : Fin 40) : Prop := ∀ i, facts (index b i)
instance (b : Fin 40) : Decidable (block b) := inferInstanceAs (Decidable (∀ i, _))

def rowValue (k : Model) (r : Row) (x : Six) : ℤ :=
  ∑ i : Vertex, modelCoeff k r i * indicator (x.val.testBit i.val)

def support (k : Model) : Prop :=
  (∀ r, (∑ i, modelCoeff k r i) = 0) ∧
  (∀ r x, rowValue k r x ≤ modelCap k x) ∧
  5 * (∑ x, modelCap k x) < 64 * 16 * modelCount k

instance (k : Model) : Decidable (support k) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))


end Levine.FiveHats.Joint.Checked
