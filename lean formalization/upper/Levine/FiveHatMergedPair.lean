import Levine.FiveHatPhysicalPair
import Levine.FiveHatSharedArrows
import Levine.FiveHatSeedCells

/-! Compatibility of any two high merged cyclic charts of one unrestricted
physical strategy. Their only hypotheses are the two actual chart
occurrences, their old normals, and the two high exterior scores. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset
open Distinct (Label)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n}

/-- The exact signed chart coordinates, six-hat placement, and common
old arrows used by the compatibility calculation are all constructed
from the two physical occurrences. -/
theorem agreement_of_merged_charts (b a : Old.Base) (A : CycleChart hn g T y (Old.chart b))
    (B : CycleChart hn g T z (Old.chart a))
    (normalA : Triangle.oldNormal A.change = Paired.mergedNormal (Old.anchor b))
    (normalB : Triangle.oldNormal B.change = Paired.mergedNormal (Old.anchor a))
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (hz : 16/5 < exterior (halfRange hn g) T z) : Nonempty (CellAgreement A B) := by
  obtain ⟨L,fresh,q,putA,positionsB⟩ := shared_layout b a A B normalA normalB
  let f := physicalFrame A.change b
  let rev := A.change.reverseAll
  let shift := normalizationShift A.change f
  let p := (Old.base b).position
  let d := viewOfChange (Old.chart a) B.change f q rev shift
  let dA := viewOfChange (Old.chart b) A.change f p rev shift
  have base : dA = Old.base b := normalized A.change b normalA
  have putB : ∀ i, L.site (d.place fresh i) = some (B.hats i) := positionsB d rfl
  have putA' : ∀ i, L.site (dA.place false i) = some (A.hats i) := by rw [base]; exact putA
  have valid : Old.Valid (Old.anchor a) d.basis :=
    other_valid A.change B.change b a normalA normalB _ q rev shift
  have nzA (w : Old.OldPoint) : Old.formal dA.basis w ≠ 0 := by
    rw [base]
    exact (base_valid b w).1
  have arrows : Old.SameArrows d dA := same_physical_arrows A B f p q rev shift L fresh nzA
    (fun w => (valid w).1) putA' putB
  rw [base] at arrows
  have aligned := physical_pair A B hT hy hz f p q rev shift b a fresh L base rfl valid q.bijective
    arrows putA putB
  obtain ⟨e,keys,cells⟩ := aligned_partition b d fresh aligned
  refine ⟨⟨e,?_,?_⟩⟩
  · intro i
    have old := keys i
    rw [←base] at old
    exact @compared_keys A.change B.change b normalA (Old.chart b) (Old.chart a) p q rev rev shift
      (Paired.rawLabel (Old.chart b) i) (Paired.rawLabel (Old.chart a) (e i)) old
  · intro w
    have hc := cells (L.project rev w)
    rw [←base] at hc
    exact (congrArg (Option.map e) (A.cell_in_layout f p rev shift L false putA' w).symm).trans
      (hc.trans (B.cell_in_layout f q rev shift L fresh putB w))

end Levine.FiveHats.Joint
