import Levine.BookPairDiagram
import Mathlib.Data.Finset.Sort
import Mathlib.Data.List.Sections

/-! After numbering the common old hats first, the two books can share
any further subset of hats. Each possible sharing is a partial matching.
Every unmatched hat in the second book receives the next fresh number. -/

namespace Levine.BookPair.Seatings

open Finset
open scoped Classical

abbrev Matching (p q : ℕ) := Fin q → Option (Fin p)

def fresh {p q} (r : Matching p q) := univ.filter fun j => r j=none

def leftHat {p q} (r : Matching p q) : Fin p → Fin (p+(fresh r).card) := Fin.castAdd _

def rightHat {p q} (r : Matching p q) (i : Fin q) : Fin (p+(fresh r).card) :=
  if h : r i=none then Fin.natAdd p (((fresh r).orderIsoOfFin rfl).symm ⟨i,by simp [fresh,h]⟩)
  else leftHat r ((r i).get (Option.isSome_iff_ne_none.mpr h))

def choices {p q} (k : ℕ) (hk : k≤p) (j : Fin q) : List (Option (Fin p)) :=
  if h : j.val<k then [some ⟨j.val,lt_of_lt_of_le h hk⟩] else
    none :: ((List.finRange p).filter fun i => k ≤ i.val).map some

def decode {p} (q : ℕ) (w : List (Option (Fin p))) : Matching p q := fun i => w[i.val]?.join

def valid {p q} (r : Matching p q) : Bool := decide (∀ i j, ∀ t : Fin p,r i=some t → r j=some t → i=j)

def all (p q k : ℕ) (hk : k≤p) : List (List (Option (Fin p))) :=
  ((List.ofFn (choices (q:=q) k hk)).sections).filter (fun w => valid (decode q w))

theorem all_overlaps {p q k m} (hp : k≤p) (hq : k≤q) (A : Fin p ↪ Fin m) (B : Fin q ↪ Fin m)
    (old : ∀ v : Fin k,A ⟨v.val,lt_of_lt_of_le v.isLt hp⟩=B ⟨v.val,lt_of_lt_of_le v.isLt hq⟩) :
    ∃ w ∈ all p q k hp, let r := decode q w
      ∃ e : Fin (p+(fresh r).card) ↪ Fin m,
        (∀ i,e (leftHat r i)=A i) ∧ ∀ j,e (rightHat r j)=B j := by
  let r (j : Fin q) : Option (Fin p) := if h : ∃ i,B j=A i then some h.choose else none
  have exactMatch (j i) : r j=some i ↔ B j=A i := by
    dsimp [r]
    split
    next h =>
      simp only [Option.some.injEq]
      exact ⟨fun eq => eq ▸ h.choose_spec,fun eq => A.injective (h.choose_spec.symm.trans eq)⟩
    next h =>
      constructor
      · intro eq
        cases eq
      · intro eq
        exact (h ⟨i,eq⟩).elim
  have inj : valid r=true := by
    apply decide_eq_true
    intro i j t hi hj
    exact B.injective (((exactMatch i t).mp hi).trans ((exactMatch j t).mp hj).symm)
  have opts (j : Fin q) : r j ∈ choices k hp j := by
    by_cases hj : j.val<k
    · have yes := (exactMatch j _).mpr (old ⟨j.val,hj⟩).symm
      simp only [choices,dif_pos hj,yes,List.mem_singleton]
    · cases h : r j with
      | none => simp [choices,hj]
      | some i =>
        have outside : k ≤ i.val := by
          by_contra! hi
          have hit := (exactMatch j i).mp h
          have eq := B.injective (hit.trans (old ⟨i.val,hi⟩))
          exact hj ((congrArg Fin.val eq).symm ▸ hi)
        simp [choices,hj,outside]
  let w := List.ofFn r
  have back : decode q w=r := by funext i;simp [decode,w,i.isLt]
  refine ⟨w,?_,?_⟩
  · apply List.mem_filter.mpr
    refine ⟨List.mem_sections.mpr (List.forall₂_iff_get.mpr ⟨by simp [w],?_⟩),by rw [back];exact inj⟩
    intro i hi hj
    simpa only [w,List.get_eq_getElem,List.getElem_ofFn] using opts ⟨i,by simpa only [w,List.length_ofFn] using hi⟩
  · dsimp only
    rw [back]
    let F := fresh r
    let iso := F.orderIsoOfFin rfl
    let split : Fin p ⊕ Fin F.card → Fin m := Sum.elim A (fun i => B (iso i).val)
    have separate (i : Fin p) (j : Fin F.card) : A i≠B (iso j).val := by
      intro eq
      have one := (exactMatch _ i).mpr eq.symm
      have zero : r (iso j).val=none := (mem_filter.mp (iso j).property).2
      rw [zero] at one
      contradiction
    have si : Function.Injective split := by
      rintro (i|i) (j|j) eq
      · exact congrArg Sum.inl (A.injective eq)
      · exact (separate i j eq).elim
      · exact (separate j i eq.symm).elim
      · exact congrArg Sum.inr (iso.injective (Subtype.ext (B.injective eq)))
    let e := finSumFinEquiv.symm.toEmbedding.trans ⟨split,si⟩
    have known (i : Fin p) : e (leftHat r i)=A i := by
      change split (finSumFinEquiv.symm (Fin.castAdd F.card i))=A i
      rw [finSumFinEquiv_symm_apply_castAdd]
      rfl
    have newHat (i : Fin F.card) : e (Fin.natAdd p i)=B (iso i).val := by
      change split (finSumFinEquiv.symm (Fin.natAdd p i))=B (iso i).val
      rw [finSumFinEquiv_symm_apply_natAdd]
      rfl
    refine ⟨e,known,fun j => ?_⟩
    cases h : r j with
    | some i =>
      rw [show rightHat r j=leftHat r i by simp [rightHat,h],known]
      exact ((exactMatch _ _).mp h).symm
    | none =>
      have hj : j∈F := by simp [F,fresh,h]
      rw [show rightHat r j=Fin.natAdd p (iso.symm ⟨j,hj⟩) by simp [rightHat,h,F,iso],newHat]
      exact congrArg (fun x : F => B x.val) (iso.apply_symm_apply ⟨j,hj⟩)

end Levine.BookPair.Seatings
