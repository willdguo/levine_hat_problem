import Levine.FiveHatCellMasses

/-! A fixed split of the shared physical frequency. One extra bin
remembers which of the two root cells receives each individual
output hat. All other old frequencies form ordinary single bins. -/

namespace Levine.FiveHats.Joint.MergedBins

open Anchor CutSpace FiniteGame Finset GraphRelabel
open Distinct (Label)
open DistinctBins (Key chartKey physicalKey)
open scoped BigOperators Classical

abbrev Bin := Key ⊕ Unit

def key (c : Change) (s : Bool) (i : Head) : Key := chartKey c (Paired.rawLabel s i)

private theorem fiber : ∀ (s : Bool) (a : Fin 5) (i j : Head),
    (Paired.rawLabel s i = Paired.rawLabel s j ∨
    (Paired.rawLabel s i).val ^^^ (Paired.rawLabel s j).val = (Paired.mergedNormal a).val) ↔
      i=j ∨ (i=(Paired.sharedPair s a).1 ∧ j=(Paired.sharedPair s a).2) ∨
        (i=(Paired.sharedPair s a).2 ∧ j=(Paired.sharedPair s a).1) := by decide +kernel

theorem same_key (c : Change) (s : Bool) (a : Fin 5)
    (hn : Triangle.oldNormal c = Paired.mergedNormal a) (i j : Head) :
    key c s i = key c s j ↔ i=j ∨ (i=(Paired.sharedPair s a).1 ∧ j=(Paired.sharedPair s a).2) ∨
      (i=(Paired.sharedPair s a).2 ∧ j=(Paired.sharedPair s a).1) := by
  rw [key,key,DistinctBins.key_eq,Triangle.old_coordinate_fiber,hn,fiber]

def name (c : Change) (s : Bool) (a : Fin 5) (j : Head) : Bin :=
  if j=(Paired.sharedPair s a).2 then .inr () else .inl (key c s j)

def assign (c : Change) (s : Bool) (a : Fin 5) (k : Key) (side : Bool) : Bin :=
  if k = key c s (Paired.sharedPair s a).1 ∧ side = false then .inr () else .inl k

theorem named_injective (c : Change) (s : Bool) (a : Fin 5)
    (hn : Triangle.oldNormal c = Paired.mergedNormal a) : Function.Injective (name c s a) := by
  intro i j eq
  by_cases hi : i=(Paired.sharedPair s a).2 <;> by_cases hj : j=(Paired.sharedPair s a).2
  · exact hi.trans hj.symm
  · simp [name,hi,hj] at eq
  · simp [name,hi,hj] at eq
  · simp only [name,if_neg hi,if_neg hj,Sum.inl.injEq] at eq
    rcases (same_key c s a hn i j).mp eq with e|⟨_,e⟩|⟨e,_⟩
    · exact e
    · exact (hj e).elim
    · exact (hi e).elim

theorem assign_eq (c : Change) (s : Bool) (a : Fin 5)
    (hn : Triangle.oldNormal c = Paired.mergedNormal a) (k : Key) (side : Bool) (j : Head) :
    assign c s a k side = name c s a j ↔ k = key c s j ∧ j ≠ Paired.low s a side := by
  let u := (Paired.sharedPair s a).1
  let v := (Paired.sharedPair s a).2
  have diff : u≠v := Paired.different_pair s a
  have kv : key c s u = key c s v := (same_key c s a hn u v).mpr (Or.inr (Or.inl ⟨rfl,rfl⟩))
  by_cases hj : j=v
  · subst j
    cases side <;> simp [assign,name,Paired.low,u,v,kv,diff,Ne.symm diff]
  · by_cases hu : j=u
    · subst j
      cases side <;> by_cases same : k = key c s u <;>
        simp [assign,name,Paired.low,u,v,hj,Ne.symm diff,same]
    · have separate : key c s u ≠ key c s j := by
        intro h
        rcases (same_key c s a hn u j).mp h with h|⟨_,h⟩|⟨_,h⟩
        · exact hu h.symm
        · exact hj h
        · exact hu h
      by_cases h : k = key c s u
      · subst k
        cases side <;> simp [assign,name,Paired.low,u,v,hj,hu,separate]
      · cases side <;> simp [assign,name,Paired.low,u,v,hj,hu,h]

theorem relabel (c : Change) (s : Bool) (a : Fin 5)
    (hn : Triangle.oldNormal c = Paired.mergedNormal a) :
    ∃ b : Bin ≃ Head ⊕ Fin 4, ∀ j, b (name c s a j) = .inl j := by
  let e : Head ↪ Bin := ⟨name c s a,named_injective c s a hn⟩
  have hc : outsideCount e = 4 := by rw [DistinctBins.outside_count]; decide
  refine ⟨(DistinctBins.completeOfCount e 4 hc).symm,fun j => ?_⟩
  exact (DistinctBins.completeOfCount e 4 hc).symm_apply_eq.mpr
    (DistinctBins.completeOfCount_left e 4 hc j).symm

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

noncomputable def rootSide (C : CycleChart hn g T y s) (a : Fin 5) (l : Fin n) : Bool :=
  decide (C.physicalMass l (Paired.sharedPair s a).2 ≤ C.physicalMass l (Paired.sharedPair s a).1)

theorem prefer_root (C : CycleChart hn g T y s) (a : Fin 5) (l : Fin n) :
    C.physicalMass l (Paired.low s a (rootSide C a l)) ≤
      C.physicalMass l (Paired.high s a (rootSide C a l)) := by
  by_cases h : C.physicalMass l (Paired.sharedPair s a).2 ≤ C.physicalMass l (Paired.sharedPair s a).1
  · simpa [rootSide,Paired.low,Paired.high,h] using h
  · simpa [rootSide,Paired.low,Paired.high,h] using le_of_not_ge h

/-- The two shared cells in a second chart are the transported root
pair, possibly read in the other order. A tie at any individual
output hat therefore receives the same physical cell in both. -/
theorem order_pair {A : CycleChart hn g T y s} {B : CycleChart hn g T z t}
    (a b : Fin 5) (normalA : Triangle.oldNormal A.change = Paired.mergedNormal a)
    (normalB : Triangle.oldNormal B.change = Paired.mergedNormal b) (h : CellAgreement A B) :
    ∃ order : Bool ≃ Bool, (∀ v, h.cells (Paired.low s a v) = Paired.low t b (order v)) ∧
      ∀ v, h.cells (Paired.high s a v) = Paired.high t b (order v) := by
  let u := (Paired.sharedPair s a).1
  let v := (Paired.sharedPair s a).2
  have diff : h.cells u ≠ h.cells v := fun e => Paired.different_pair s a (h.cells.injective e)
  have same : key B.change t (h.cells u) = key B.change t (h.cells v) :=
    (h.key u).symm.trans (((same_key A.change s a normalA u v).mpr (Or.inr (Or.inl ⟨rfl,rfl⟩))).trans (h.key v))
  rcases (same_key B.change t b normalB _ _).mp same with bad|⟨left,right⟩|⟨left,right⟩
  · exact (diff bad).elim
  · refine ⟨Equiv.refl _,?_,?_⟩ <;> intro x <;> cases x <;> first | exact left | exact right
  · let neg : Bool ≃ Bool := Function.Involutive.toPerm Bool.not (by intro x; cases x <;> rfl)
    refine ⟨neg,?_,?_⟩ <;> intro x <;> cases x <;> first | exact left | exact right

end Levine.FiveHats.Joint.MergedBins
