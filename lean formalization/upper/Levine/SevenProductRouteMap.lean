import Levine.SevenProductSigned
import Levine.SevenProductBasisCases
import Levine.SevenProductCases
import Levine.SevenProductSurvivors
import Levine.SevenProductAligned

/-! Every physical seven-hat self-pair enters one of the normalized
placements. Thirty of them can support two high exteriors. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 150000000

def missing (r : Overlap) : List (Fin 7) := (List.finRange 7).filter fun i => (r i).isNone

private theorem missing_sorted (r : Overlap) : (outside r).sort (·≤·)=missing r := by
  apply List.eq_of_perm_of_sorted _ ((outside r).sort_sorted (·≤·))
    ((List.pairwise_le_finRange 7).filter _)
  apply (List.perm_ext_iff_of_nodup ((outside r).sort_nodup (·≤·))
    ((List.nodup_finRange 7).filter _)).mpr
  intro i
  simp [outside,List.mem_finRange]

theorem missing_length (r : Overlap) : (missing r).length=(outside r).card := by
  rw [← missing_sorted,Finset.length_sort]

def fastSecond (r : Overlap) (j : Fin 7) : ℕ := match r j with
  | some i => i.val
  | none => 7+(missing r).idxOf j

theorem fastSecond_eq (r : Overlap) (j : Fin 7) : fastSecond r j=(secondHat r j).val := by
  cases eq : r j with
  | some i => simp [fastSecond,secondHat,eq,firstHat]
  | none =>
    simp only [fastSecond,secondHat,eq,dif_pos]
    congr 1
    rw [Finset.orderIsoOfFin_symm_apply,missing_sorted]

def situated (f : Signed.Row) (r : Overlap) (v : Layout) : Bool :=
  v.firstRead==f.leftTable && v.secondRead==f.rightTable && v.reverse==f.reversal &&
    v.extra==(missing r).length &&
    (List.finRange 7).all (fun j => (v.b j).val==fastSecond r j)

def separated (r : Overlap) : Bool :=
  (List.finRange 7).all fun i => (List.finRange 7).all fun j =>
    !(r i).isSome || !(r i==r j) || i==j

def available (p : List (Fin 7×Fin 7)) (i : Fin 7) : List (Option (Fin 7)) :=
  match p.find? (fun x => x.1==i) with
  | some x => [some x.2]
  | none => none :: ((List.finRange 7).filter (fun j => p.all fun x => x.2!=j)).map some

private theorem mem_available {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (p : List (Fin 7×Fin 7)) (H : Covers p r) (i : Fin 7) : r i∈available p i := by
  unfold available
  cases sel : p.find? (fun x => x.1==i) with
  | some x => simpa only [options,sel] using mem_options p r H i
  | none =>
    cases eq : r i with
    | none => exact List.mem_cons_self
    | some j =>
      apply List.mem_cons_of_mem
      apply List.mem_map.mpr ⟨j,List.mem_filter.mpr ⟨List.mem_finRange j,?_⟩,rfl⟩
      apply List.all_eq_true.mpr
      intro x hx
      apply bne_iff_ne.mpr
      intro same
      have rx : r x.1=some j := (H x hx).trans (congrArg some same)
      have both : x.1=i := B.injective (((E _ _).mp rx).trans ((E _ _).mp eq).symm)
      exact List.find?_eq_none.mp sel x hx (beq_iff_eq.mpr both)

def overlapChoices (p : List (Fin 7×Fin 7)) : List (List (Option (Fin 7))) :=
  ((List.ofFn (available p)).sections).filter fun l => separated (assignment l)

theorem mem_overlapChoices {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (p : List (Fin 7×Fin 7)) (h : Covers p r) : List.ofFn r∈overlapChoices p := by
  have m : List.ofFn r∈(List.ofFn (available p)).sections := by
    apply List.mem_sections.mpr
    rw [List.forall₂_iff_get]
    refine ⟨by simp,?_⟩
    intro i hi hj
    let j : Fin 7 := ⟨i,by simpa only [List.length_ofFn] using hi⟩
    simpa only [List.get_eq_getElem,List.getElem_ofFn] using mem_available A B r E p h j
  apply List.mem_filter.mpr ⟨m,?_⟩
  rw [assigned]
  have inj := injectiveSome_of_exact A B r E
  simp only [injectiveSome,decide_eq_true_eq] at inj
  apply List.all_eq_true.mpr
  intro i _
  apply List.all_eq_true.mpr
  intro j _
  by_cases h₁ : (r i).isSome=true
  · by_cases h₂ : r i=r j
    · simp [inj i j h₁ h₂]
    · simp [h₂]
  · simp [Bool.eq_false_iff.mpr h₁]

end Levine.SevenProduct
