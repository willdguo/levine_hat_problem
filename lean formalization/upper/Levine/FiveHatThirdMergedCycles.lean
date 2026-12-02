import Levine.FiveHatThirdPartition

/-! Realize the common repeated-frequency split on an original cyclic
chart. Its visible order and its collection of hidden hats can both
depend on the current observation. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint HiddenSigns
open DistinctBins (Key physicalKey chartKey)
open scoped BigOperators Classical

open private local_upper from Levine.FiveHatMergedRouting

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {s : Bool}

def cycleChart (a : Fin 5) (B : Seed hn g T y (oldKind s a)) : CycleChart hn g T y s where
  change := B.change
  hats := B.hats
  placed := by simpa only [shape,(old_data s a).1,(old_data s a).2.1,↓reduceIte] using B.placed

private theorem cycle_normal (a : Fin 5) (B : Seed hn g T y (oldKind s a)) :
    Triangle.oldNormal (cycleChart a B).change=Paired.mergedNormal a := by
  simpa only [cycleChart,normal,(old_data s a).1,(old_data s a).2.2,↓reduceIte] using B.old

private theorem cycle_label (a : Fin 5) (B : Seed hn g T y (oldKind s a)) (j : Head) :
    B.key j=chartKey B.change (Paired.rawLabel s j) := by
  simp only [Seed.key,refs,(old_data s a).1,(old_data s a).2.1,↓reduceIte]

private theorem cycle_heavier : ∀ (s : Bool) (a : Fin 5) (b : Bool),
    member (oldKind s a) b=Paired.high s a b ∧ member (oldKind s a) (!b)=Paired.low s a b := by decide +kernel

private theorem cycle_mass (a : Fin 5) (B : Seed hn g T y (oldKind s a)) (l : Fin n) (j : Head) :
    B.mass l j=(cycleChart a B).physicalMass l j := by
  unfold Seed.mass CycleChart.physicalMass
  apply Finset.expect_congr rfl
  intro w _
  simp only [Seed.cell,Mixed.cell,Seed.word,CycleChart.physicalCell,CycleChart.observedWord,cellOn,cycleChart,
    (old_data s a).1,(old_data s a).2.1,↓reduceIte]

theorem cycle_slices (a : Fin 5) (B : Seed hn g T y (oldKind s a))
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (side : Fin n→Bool) (heavy : Heavy B side) (bin : Fin n→Head ⊕ Fin 4)
    (route : ∀ l j,bin l=.inl j ↔ physicalKey T l=B.key j ∧ j≠member (oldKind s a) (!(side l))) :
    ∀ u rest, (∑ z : FlipPattern, halfRange hn g ((y+T u)+Flips.binShift bin (Flips.flipBits z,rest))) ≤ 32*(2/5) := by
  let C := cycleChart a B
  have o := cycle_normal a B
  obtain ⟨m,e,place⟩ := C.input_equiv
  let p := C.physicalInputs e a
  have hheavy : p.Heavier side := by
    intro l
    change (∑ q,(C.physicalInputs e a).mass l _ q) ≤ ∑ q,(C.physicalInputs e a).mass l _ q
    rw [C.local_mass a e place,C.local_mass a e place]
    have h := heavy l
    change B.mass l (member (oldKind s a) (!(side l))) ≤ B.mass l (member (oldKind s a) (side l)) at h
    rw [(cycle_heavier s a (side l)).1,(cycle_heavier s a (side l)).2,cycle_mass,cycle_mass] at h
    exact h
  have realRoute (l j) : bin l=.inl j ↔ MergedBins.hit s a (side l) (siteCode C.change (extend T y) l) j := by
    rw [route,cycle_label,(cycle_heavier s a (side l)).2]
    change (physicalKey T l=chartKey C.change (Paired.rawLabel s j) ∧ _) ↔ _
    rw [←DistinctBins.key_site C.change T y l,DistinctBins.key_eq,Triangle.old_coordinate_fiber,
      show Triangle.oldNormal C.change=Paired.mergedNormal a from o]
    rfl
  intro u rest
  let tw := fun j => seedBit C.change u (Paired.rawLabel s j)
  let fixed := (y+T u)+Flips.binShift bin (tw,0)
  let os := fun x w => (Flips.modeAt bin fixed rest (p.choose x w)).2
  let f := p.chosenRule side (siteCode C.change (extend T y)) os
  have hu := local_upper C a o hT hy e place side hheavy os
  have bound : (Distinct.actualMeanHalfRange f : ℝ) ≤ 2/5 :=
    (Rat.cast_le.mpr hu).trans_eq (by norm_num)
  have hm (x w) : (f x w).2=Flips.modeAt bin fixed rest (Flips.chartStrategy C.change.reverseAll g (Flips.inputs e (x,w))) :=
    MergedBins.actual_mode C a o side bin realRoute u rest (p.choose x w)
  rw [Flips.shift_reference_signs (halfRange hn g) _ _ _ tw]
  have h := Flips.physical_slice hn e (Flips.chartStrategy C.change.reverseAll g) bin fixed rest f hm
  simp only [Flips.chart_halfRange] at h
  exact h.trans (mul_le_mul_of_nonneg_left bound (by norm_num))

end Levine.FiveHats.Third.Mixed
