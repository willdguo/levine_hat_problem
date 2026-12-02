import Levine.FiveHatThirdMergedCycles
import Levine.FiveHatThirdPhysical

/-! Transport the actual heavier input masses to the new chart's
reference cells, then apply its verified scalar price on a slice of
the fixed physical partition. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint HiddenSigns
open DistinctBins (Key physicalKey chartKey)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n} {y : Observations n}

def newChart (b : Fin 4) (B : Seed hn g T y (newKind b)) : Third.Chart hn g T y where
  change := B.change
  hats := B.hats
  placed := by simpa only [shape,(new_data b).1,Bool.false_eq_true,if_false] using B.placed

private theorem new_normal (b : Fin 4) (B : Seed hn g T y (newKind b)) :
    Triangle.oldNormal (newChart b B).change=Third.normal (newIndex (newKind b)) := by
  simpa only [newChart,normal,(new_data b).1,Bool.false_eq_true,if_false] using B.old

private theorem new_hit : ∀ (b : Fin 4) (side : Bool) (r : Distinct.Label) (j : Head),
    binFor (newIndex (newKind b)) side r=some j ↔
      (r=Third.labels j ∨ r.val ^^^ (Third.labels j).val=(Third.normal (newIndex (newKind b))).val) ∧
      j≠member (newKind b) (!side) := by decide +kernel

private theorem new_heavier : ∀ (b : Fin 4) (side : Bool),
    (ordered (newIndex (newKind b)) side).1=member (newKind b) side ∧
    (ordered (newIndex (newKind b)) side).2=member (newKind b) (!side) := by decide +kernel

private theorem cell_of_tape (b : Fin 4) (x : FlipPattern) (j : Head) : Mixed.cell (newKind b) (Third.graphWord x)=some j ↔
    rawCell (template (newIndex (newKind b))) x=j.val := by
  simp only [Mixed.cell,(new_data b).1,Bool.false_eq_true,if_false,reflected_word]
  by_cases h : rawCell (template (newIndex (newKind b))) x<5
  · simp only [dif_pos h,Option.some.injEq,Fin.ext_iff]
  · have ne : rawCell (template (newIndex (newKind b))) x≠j.val := fun e=>h (e▸j.isLt)
    simp [h,ne]

private theorem new_mass (b : Fin 4) (B : Seed hn g T y (newKind b)) {m : ℕ} (e : Hat m≃Fin n)
    (place : ∀ i : Head,e (.inl i)=B.hats i) (l : Fin n) (j : Head) :
    inputMass (template (newIndex (newKind b))) ((newChart b B).site e) l j = B.mass l j := by
  unfold inputMass Seed.mass
  rw [average_pair]
  apply Fintype.expect_equiv ((Flips.inputs e).trans (flipChoice n B.change.reverseAll))
  intro q
  let w := (flipChoice n B.change.reverseAll) (Flips.inputs e q)
  have input (i : Head) : Flips.inputs e q (B.hats i)=Flips.visible q.1 i := by
    rw [←place]
    change Sum.elim (Flips.visible q.1) q.2 (e.symm (e (.inl i)))=_
    rw [e.symm_apply_apply]
    rfl
  have word : B.word w=Third.graphWord q.1 := by
    apply congrArg FiveHatAnchor.code
    funext i
    exact (flip_choice_bit B.change.reverseAll (Flips.inputs e q) (B.hats i)).trans (input i)
  have same : B.cell w=some j ↔ rawCell (template (newIndex (newKind b))) q.1=j.val := by
    rw [Seed.cell,word,cell_of_tape]
  have site : (newChart b B).site e q.1 q.2=g w := by
    change Flips.chartStrategy B.change.reverseAll g (Flips.inputs e q)=g (flipChoice n B.change.reverseAll (Flips.inputs e q))
    cases B.change.reverseAll <;> rfl
  change (if rawCell (template (newIndex (newKind b))) q.1=j.val ∧ (newChart b B).site e q.1 q.2=l then _ else _) =
    if B.cell w=some j ∧ g w=l then _ else _
  simp only [same,site]

theorem third_slices (b : Fin 4) (B : Seed hn g T y (newKind b))
    (axes : ∀ x,AxisRow (template (newIndex (newKind b))) x) (prices : PriceChecks (newIndex (newKind b)))
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (side : Fin n→Bool) (heavy : Heavy B side) (bin : Fin n→Head ⊕ Fin 4)
    (route : ∀ l j,bin l=.inl j ↔ physicalKey T l=B.key j ∧ j≠member (newKind b) (!(side l))) :
    ∀ u rest, (∑ z : FlipPattern, halfRange hn g ((y+T u)+Flips.binShift bin (Flips.flipBits z,rest))) ≤ 32*(2/5) := by
  let C := newChart b B
  let a := newIndex (newKind b)
  obtain ⟨m,e,place⟩ := C.input_equiv
  have hheavy : Heavier a (C.site e) side := by
    intro l
    rw [new_mass b B e place,new_mass b B e place,(new_heavier b (side l)).1,(new_heavier b (side l)).2]
    exact heavy l
  have realRoute (l j) : bin l=.inl j ↔ binFor a (side l) (siteCode C.change (extend T y) l)=some j := by
    rw [route,new_hit]
    change (_=chartKey C.change (refs (newKind b) j) ∧ _) ↔ _
    rw [show refs (newKind b) j=Third.labels j by simp [refs,(new_data b).1],
      ←DistinctBins.key_site C.change T y l,DistinctBins.key_eq,Triangle.old_coordinate_fiber,new_normal b B]
  exact C.slices a (new_normal b B) axes prices hT hy e place side hheavy bin realRoute

end Levine.FiveHats.Third.Mixed
