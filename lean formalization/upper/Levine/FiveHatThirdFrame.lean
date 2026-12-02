import Levine.FiveHatThirdRoster
import Levine.FiveHatThirdSeeds

/-! Normalize an actual third-graph root in the common old coordinates.
The second graph can use any of the fourteen merged presentations. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint QuotientBridge
open Distinct (Label)
open scoped BigOperators Classical

open private view_ext point_code normal_value orthogonal raw_nonzero element_val from Levine.FiveHatChangeBasis
open private axes_reached oldForm from Levine.FiveHatSeedCells

theorem base_registered : ∀ b : Roster.Base, let d := Roster.base b
    d.kind=newKind b ∧ d.frame.second=second (newKind b) ∧ d.frame.reverse=false ∧ d.frame.shift=0 ∧
    Function.Bijective d.frame.position ∧ Roster.Valid (Roster.normalId (newKind b)) d.frame.basis ∧
    ∀ i,SevenHat.oddDot (normal (newKind b)).val (d.frame.basis i).val=false := by decide +kernel

noncomputable def firstFrame (c : Change) (b : Roster.Base) (i : Fin 3) : Three :=
  (c.basis (pointOfNat ((Roster.base b).frame.basis i).val)).1

theorem normalized (c : Change) (b : Roster.Base) (old : Triangle.oldNormal c=normal (newKind b)) :
    viewOfChange (second (newKind b)) c (firstFrame c b) (Roster.base b).frame.position c.reverseAll
      (normalizationShift c (firstFrame c b)) = (Roster.base b).frame := by
  obtain ⟨_,s,r,w,_,_,ortho⟩ := base_registered b
  refine view_ext (d:=viewOfChange (second (newKind b)) c (firstFrame c b) (Roster.base b).frame.position
    c.reverseAll (normalizationShift c (firstFrame c b))) (e:=(Roster.base b).frame) s.symm ?_ rfl ?_ ?_
  · funext i
    have h := (orthogonal _ _).mp (ortho i)
    rw [←old,normal_value] at h
    have ho : origin c (firstFrame c b) i=pointOfNat ((Roster.base b).frame.basis i).val := by
      apply c.basis.injective
      rw [origin,LinearEquiv.apply_symm_apply]
      exact Prod.ext rfl h.symm
    change pointCode (origin c (firstFrame c b) i)=_
    rw [ho,point_code]
  · rw [r]
    exact Bool.xor_self _
  · rw [w]
    apply Fin.ext
    change _ ^^^ (_ ^^^ 0)=0
    simp

theorem first_nonzero (c : Change) (b : Roster.Base) (hc : Triangle.oldNormal c=normal (newKind b)) (p : Old.OldPoint) :
    blend p (firstFrame c b)≠0 := by
  let f := firstFrame c b
  have h := formal_direction c (second (newKind b)) f (Roster.base b).frame.position c.reverseAll (normalizationShift c f) p
  rw [normalized c b hc] at h
  have nz := raw_nonzero.mpr (((base_registered b).2.2.2.2.2.1 p).1)
  intro hz
  rw [hz,show ((0:Three),(0:Bit))=(0:Four) by rfl,map_zero] at h
  exact nz h

theorem second_valid (c d : Change) (b : Roster.Base) (k : Kind)
    (hc : Triangle.oldNormal c=normal (newKind b)) (hd : Triangle.oldNormal d=normal k)
    (pos : Head→Head) (rev : Bool) (shift : Fin 8) :
    Roster.Valid (Roster.normalId k) (viewOfChange (second k) d (firstFrame c b) pos rev shift).basis := by
  intro p
  let f := (viewOfChange (second k) d (firstFrame c b) pos rev shift).basis
  have h := formal_direction d (second k) (firstFrame c b) pos rev shift p
  constructor
  · apply raw_nonzero.mp
    rw [h]
    intro hz
    have hp := congrArg d.basis hz
    rw [LinearEquiv.apply_symm_apply,map_zero] at hp
    exact first_nonzero c b hc p (congrArg Prod.fst hp)
  · rw [Roster.normal_val,←element_val p f]
    apply (orthogonal _ _).mpr
    rw [←hd,normal_value,element_val,h,LinearEquiv.apply_symm_apply]

theorem key_of_frames (c d : Change) (b : Roster.Base) (hc : Triangle.oldNormal c=normal (newKind b))
    {s t : Bool} {p q : Head→Head} {u v : Bool} {w : Fin 8} {r z : Label}
    (eq : (viewOfChange s c (firstFrame c b) p u w).old r=(viewOfChange t d (firstFrame c b) q v w).old z) :
    DistinctBins.chartKey c r=DistinctBins.chartKey d z := by
  let f := firstFrame c b
  have tapes : (fun i => oldForm c r (f i))=fun i => oldForm d z (f i) := @old_read_eq s t c d f p q u v w r z eq
  funext j
  obtain ⟨v,hv⟩ := axes_reached f (first_nonzero c b hc) j
  change oldForm c r (DistinctBins.axis j)=oldForm d z (DistinctBins.axis j)
  rw [←hv,map_blend,map_blend,tapes]

end Levine.FiveHats.Third.Mixed
