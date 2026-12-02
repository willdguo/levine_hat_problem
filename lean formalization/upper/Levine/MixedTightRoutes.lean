import Levine.MixedBasisFilter

/-! When a vertex has a forced image on an old edge, that image is already
occupied. Removing these images from the choices at every free vertex
preserves every injective completion and shortens the mixed book search. -/

namespace Levine.Mixed.BasisFilter

open OldProfile Terminal
open SevenProduct (Frame Square Triple preferred)
open private oldPairs old_pairs from Levine.MixedBasisFilter
open private freshList hatNum from Levine.MixedFastLayout

def forced {m} (p : List (Fin m×Fin 7)) (i : Fin m) := (p.find? (fun e => e.1==i)).map Prod.snd

def tightOptions {m} (p : List (Fin m×Fin 7)) (i : Fin m) : List (Option (Fin 7)) :=
  match forced p i with
  | some v => [some v]
  | none => none :: ((List.finRange 7).filter fun v => !((List.finRange m).any fun j => forced p j==some v)).map some

private theorem forced_value {m} {p : List (Fin m×Fin 7)} {r : Overlap m}
    (h : ∀ i,r i∈options p i) {j : Fin m} {v : Fin 7} (fix : forced p j=some v) : r j=some v := by
  specialize h j
  cases hp : p.find? (fun e => e.1==j) with
  | none => simp [forced,hp] at fix
  | some e =>
    simp only [forced,hp,Option.map_some,Option.some.injEq] at fix
    simpa only [options,hp,List.mem_singleton,fix] using h

private theorem retained {m} (p : List (Fin m×Fin 7)) (r : Overlap m)
    (h : ∀ i,r i∈options p i) (inj : injectiveSome r=true) (i : Fin m) : r i∈tightOptions p i := by
  cases fix : forced p i with
  | some v => simp [tightOptions,fix,forced_value h fix]
  | none =>
    cases hv : r i with
    | none => simp [tightOptions,fix]
    | some v =>
      have unused : ∀ j∈List.finRange m,forced p j≠some v := by
        intro j _ yes
        have atJ := forced_value h yes
        have same := (of_decide_eq_true inj) i j (by rw [hv];rfl) (hv.trans atJ.symm)
        exact (by rw [←same,fix] at yes;contradiction)
      simp [tightOptions,fix,unused]

def tightCompletions {m} (p : List (Fin m×Fin 7)) :=
  ((List.ofFn (tightOptions p)).sections).filter fun w => injectiveSome (assignment m w)

theorem tight_complete {m} (p : List (Fin m×Fin 7)) (w : List (Option (Fin 7))) (hw : w∈completions p) :
    w∈tightCompletions p := by
  obtain ⟨sections,inj⟩ := List.mem_filter.mp hw
  obtain ⟨len,items⟩ := List.forall₂_iff_get.mp (List.mem_sections.mp sections)
  simp only [List.length_ofFn] at len
  let r := assignment m w
  have atI (i : Fin m) : r i=w[i.val]'(by omega) := by simp [r,assignment,List.getElem?_eq_getElem,show i.val<w.length by omega]
  have opts (i : Fin m) : r i∈options p i := by
    rw [atI]
    simpa only [List.get_eq_getElem,List.getElem_ofFn] using items i.val (by omega) (by simpa)
  apply List.mem_filter.mpr
  refine ⟨List.mem_sections.mpr (List.forall₂_iff_get.mpr ⟨by simpa,?_⟩),inj⟩
  intro i hi hj
  let k : Fin m := ⟨i,by omega⟩
  have member := retained p r opts inj k
  rw [atI] at member
  simpa only [k,List.get_eq_getElem,List.getElem_ofFn] using member

def hatSignature {m : ℕ} (w : List (Option (Fin 7))) : ℕ×ℕ :=
  let r := assignment m w
  ((freshList r).length,pack 32 m (hatNum r))

def readSignature (f : Frame) (s : Square) : ℕ :=
  pack 16 16 (fun i => (read f (shiftCode s) i).val)

/-- The two reading tables are constant throughout one group of completions. -/
theorem check_group {c : Fin 10} {k l : Slot} {t : Triple} {rows : List Layout}
    (rev : Bool) (s : Square) (left right : ℕ) (p : List (Fin (coreScreen c).size×Fin 7))
    (only : ∀ b : Bool, ∀ u : Square, Consistent (oldPairs c k t u b)=true → b=rev ∧ u=s)
    (fixed : oldPairs c k t s rev=p)
    (L : readSignature (preferred k) 0=left) (R : readSignature (frame t l) s=right)
    (cover : (tightCompletions p).all (fun w => let h := hatSignature (m:=(coreScreen c).size) w
      rows.contains ⟨c,h.1,h.2,left,right,rev⟩)=true) : routes c k l t rows=true := by
  apply List.all_eq_true.mpr
  intro b _
  apply List.all_eq_true.mpr
  intro u _
  by_cases ok : Consistent (oldPairs c k t u b)=true
  · obtain ⟨rfl,rfl⟩ := only b u ok
    rw [fixed] at ok ⊢
    simp only [ok,Bool.not_true,Bool.false_or]
    apply List.all_eq_true.mpr
    intro w hw
    have member := List.all_eq_true.mp cover w (tight_complete p w hw)
    change rows.contains ⟨c,_,_,readSignature (preferred k) 0,readSignature (frame t l) u,b⟩=true
    rw [L,R]
    exact member
  · simp [Bool.eq_false_iff.mpr ok]

end Levine.Mixed.BasisFilter
