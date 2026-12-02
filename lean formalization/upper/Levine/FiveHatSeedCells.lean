import Levine.FiveHatCellAgreement
import Levine.FiveHatChangeBasis
import Levine.FiveHatUnionLayout
import Levine.FiveHatDistinctBins

/-! Read the normalized six-slot cell back on an original physical word.
The projected labels agree as characters of the original anchor. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset GraphRelabel HiddenSigns
open Distinct (Label)
open scoped BigOperators Classical

def cellOn (s : Bool) (x : FlipPattern) : Option Head :=
  let k := referenceCell s x
  if h : k < 5 then some ⟨k,h⟩ else none

theorem cellOn_eq (s : Bool) (x : FlipPattern) (i : Head) :
    cellOn s x = some i ↔ referenceCell s x = i.val := by
  by_cases h : referenceCell s x < 5
  · simp only [cellOn,dif_pos h,Option.some.injEq,Fin.ext_iff]
  · have ne : referenceCell s x ≠ i.val := fun eq => h (eq ▸ i.isLt)
    simp [cellOn,h,ne]

private theorem axes_reached : ∀ f : Fin 3 → Three, (∀ p : Old.OldPoint, blend p f ≠ 0) →
    ∀ j, ∃ p, blend p f = DistinctBins.axis j := by decide +kernel

private def oldForm (c : Change) (q : Label) : Three →ₗ[Bit] Bit :=
  (Triangle.undoLabel c q).comp (LinearMap.inl Bit Three Bit)

theorem compared_keys (c d : Change) (b : Old.Base)
    (hn : Triangle.oldNormal c = Paired.mergedNormal (Old.anchor b))
    {s t : Bool} {p q : Head → Head} {u v : Bool} {shift : Fin 8} {r z : Label}
    (h : (viewOfChange s c (physicalFrame c b) p u shift).old r =
      (viewOfChange t d (physicalFrame c b) q v shift).old z) :
    DistinctBins.chartKey c r = DistinctBins.chartKey d z := by
  let f := physicalFrame c b
  have tapes : (fun i => oldForm c r (f i)) = fun i => oldForm d z (f i) :=
    @old_read_eq s t c d f p q u v shift r z h
  funext j
  obtain ⟨w,hw⟩ := axes_reached f (base_direction_nonzero c b hn) j
  change oldForm c r (DistinctBins.axis j) = oldForm d z (DistinctBins.axis j)
  rw [←hw,map_blend,map_blend,tapes]

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

def CycleChart.observedWord (C : CycleChart hn g T y s) (w : Word n) : FlipPattern :=
  FiveHatAnchor.code (fun i => (w (C.hats i)).xor C.change.reverseAll)

def CycleChart.physicalCell (C : CycleChart hn g T y s) (w : Word n) : Option Head :=
  cellOn s (cyclicWord s (C.observedWord w))

def Layout.project (L : Layout n) (rev : Bool) (w : Word n) (i : Vertex) : Bool :=
  (L.site i).elim false (fun k => (w k).xor rev)

theorem CycleChart.cell_in_layout (C : CycleChart hn g T y s) (frame : Fin 3 → Three)
    (pos : Head → Head) (rev : Bool) (shift : Fin 8) (layout : Layout n) (fresh : Bool)
    (place : ∀ i, layout.site ((viewOfChange s C.change frame pos rev shift).place fresh i) = some (C.hats i))
    (w : Word n) :
    (viewOfChange s C.change frame pos rev shift).cell fresh (layout.project rev w) = C.physicalCell w := by
  let d := viewOfChange s C.change frame pos rev shift
  have hi (i : Head) : ((layout.project rev w) (d.place fresh i)).xor d.reverse =
      (w (C.hats i)).xor C.change.reverseAll := by
    simp only [Layout.project,show layout.site (d.place fresh i) = some (C.hats i) from place i, Option.elim_some]
    change ((w _).xor rev).xor (C.change.reverseAll.xor rev) = _
    cases w (C.hats i) <;> cases rev <;> cases C.change.reverseAll <;> rfl
  have hw : d.word fresh (layout.project rev w) = C.observedWord w := by
    change FiveHatAnchor.code _ = FiveHatAnchor.code _
    exact congrArg FiveHatAnchor.code (funext hi)
  change cellOn s (cyclicWord s (d.word fresh _)) = cellOn s (cyclicWord s (C.observedWord w))
  rw [hw]

/-- The aligned partition on six slots is an actual partition of the
entire physical input space, including hats outside either cycle. -/
structure CellAgreement (A : CycleChart hn g T y s) (B : CycleChart hn g T z t) where
  cells : Head ≃ Head
  key : ∀ i, DistinctBins.chartKey A.change (Paired.rawLabel s i) =
    DistinctBins.chartKey B.change (Paired.rawLabel t (cells i))
  physical : ∀ w, (A.physicalCell w).map cells = B.physicalCell w

end Levine.FiveHats.Joint
