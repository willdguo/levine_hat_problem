import Levine.CorePair
import Mathlib.Data.Finset.Sort

/-! Number the seven hats of the exceptional graph first. Every hat from a second core
that does not occur in the first receives a fresh number, in its own order. -/

namespace Levine.Mixed

open Finset
open scoped Classical

abbrev Overlap (q : ℕ) := Fin q → Option (Fin 7)

def outside {q : ℕ} (r : Overlap q) := univ.filter fun i => r i=none

def width {q : ℕ} (r : Overlap q) := 7+(outside r).card

def firstHat {q : ℕ} (r : Overlap q) : Fin 7 → Fin (width r) := Fin.castAdd _

def secondHat {q : ℕ} (r : Overlap q) (k : Fin q) : Fin (width r) :=
  if h : r k = none then
    Fin.natAdd 7 (((outside r).orderIsoOfFin rfl).symm ⟨k,by simp [outside,h]⟩)
  else firstHat r ((r k).getD 0)

def Exact {q n : ℕ} (r : Overlap q) (A : Fin 7 ↪ Fin n) (B : Fin q ↪ Fin n) : Prop :=
  ∀ i j, r i = some j ↔ B i=A j

theorem actual_overlap {q n : ℕ} (A : Fin 7 ↪ Fin n) (B : Fin q ↪ Fin n) : ∃ r, Exact r A B := by
  let r (i : Fin q) : Option (Fin 7) := if h : ∃ j, B i=A j then some h.choose else none
  refine ⟨r,fun i j => ?_⟩
  dsimp [r]
  split
  next h =>
    simp only [Option.some.injEq]
    exact ⟨fun e => e ▸ h.choose_spec,fun e => A.injective (h.choose_spec.symm.trans e)⟩
  next h =>
    constructor
    · intro e
      cases e
    · intro e
      exact (h ⟨j,e⟩).elim

/-- The normalized numbering is an injection into the original physical hats,
with no assumption on the number or multiplicity of cross-chart coincidences. -/
theorem exact_embedding {q n : ℕ} (A : Fin 7 ↪ Fin n) (B : Fin q ↪ Fin n) (r : Overlap q) (h : Exact r A B) :
    ∃ e : Fin (width r) ↪ Fin n,
       (∀ i,e (firstHat r i)=A i) ∧ ∀ j,e (secondHat r j)=B j := by
  let F := outside r
  let iso := F.orderIsoOfFin rfl
  let f : Fin 7 ⊕ Fin F.card → Fin n := Sum.elim A (fun j => B (iso j).1)
  have sep (i : Fin 7) (j : Fin F.card) : A i ≠ B (iso j).1 := by
    intro eq
    have none : r (iso j).1=Option.none := (Finset.mem_filter.mp (iso j).2).2
    have some := (h _ i).mpr eq.symm
    simp_all
  have inj : Function.Injective f := by
    rintro (i|i) (j|j) eq
    · exact congrArg _ (A.injective eq)
    · exact (sep i j eq).elim
    · exact (sep j i eq.symm).elim
    · exact congrArg _ (iso.injective (Subtype.ext (B.injective eq)))
  let e : Fin (width r) ↪ Fin n := finSumFinEquiv.symm.toEmbedding.trans ⟨f,inj⟩
  have left (i : Fin 7) : e (firstHat r i)=A i := by
    change f (finSumFinEquiv.symm (Fin.castAdd F.card i))=A i
    rw [finSumFinEquiv_symm_apply_castAdd]
    rfl
  have right (i : Fin F.card) : e (Fin.natAdd 7 i)=B (iso i).1 := by
    change f (finSumFinEquiv.symm (Fin.natAdd 7 i))=B (iso i).1
    rw [finSumFinEquiv_symm_apply_natAdd]
    rfl
  refine ⟨e,left,fun j => ?_⟩
  cases eq : r j with
  | some i =>
    rw [show secondHat r j=firstHat r i by simp [secondHat,eq],left]
    exact ((h _ _).mp eq).symm
  | none =>
    have hj : j∈F := by simp [F,outside,eq]
    rw [show secondHat r j=Fin.natAdd 7 (iso.symm ⟨j,hj⟩) by simp [secondHat,eq,F,iso],right]
    exact congrArg (fun k : F => B k.1) (iso.apply_symm_apply ⟨j,hj⟩)

end Levine.Mixed
