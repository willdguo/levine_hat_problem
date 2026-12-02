import Levine.SevenProductShape
import Mathlib.Data.List.Sections
import Mathlib.Data.List.Forall2

/-! Exhausting the physical vertex identifications left open by the old
edges. A second-chart vertex either coincides with an identified first-chart
vertex or is assigned its own fresh position. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192

def constraints (k : Slot) (t : Triple) (s : Square) (rev : Bool) : List (Fin 7 × Fin 7) :=
  (List.finRange 7).flatMap fun i =>
    let a := swapEnds (rev != SevenHat.oddDot s.val (i.val+1)) ((preferred k).oldEdges i)
    let b := tripleEdges t i
    [(b.1,a.1),(b.2,a.2)]

def Consistent (p : List (Fin 7 × Fin 7)) : Bool :=
  p.all fun x => p.all fun y => ((x.1 == y.1) == (x.2 == y.2))

def Covers (p : List (Fin 7 × Fin 7)) (R : Overlap) : Prop := ∀ x ∈ p,R x.1=some x.2

def constrained (k : Slot) (h : Frame) (s : Square) (b : Bool) (R : Overlap)
    (orientation : oriented (preferred k) h s b R) :
    Covers (constraints k h.triple s b) R := by
  intro x hx
  obtain ⟨i,_,hxi⟩ := List.mem_flatMap.mp hx
  rw [tripleEdges_frame] at hxi
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hxi
  rcases hxi with rfl|rfl
  · exact (orientation i).1
  · exact (orientation i).2

theorem consistent_of_covers {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (p : List (Fin 7 × Fin 7)) (H : Covers p r) : Consistent p=true := by
  apply List.all_eq_true.mpr
  intro x hx
  apply List.all_eq_true.mpr
  intro y hy
  have ex := (E _ _).mp (H _ hx)
  have ey := (E _ _).mp (H _ hy)
  apply beq_iff_eq.mpr
  apply Bool.eq_iff_iff.mpr
  simpa only [beq_iff_eq] using (show x.1=y.1 ↔ x.2=y.2 from
    ⟨fun q => A.injective ((ex.symm.trans (congrArg B q)).trans ey),
     fun q => B.injective ((ex.trans (congrArg A q)).trans ey.symm)⟩)

def options (p : List (Fin 7 × Fin 7)) (k : Fin 7) : List (Option (Fin 7)) :=
  match p.find? (fun x => x.1 == k) with
  | some pair => [some pair.2]
  | none => none :: (List.finRange 7).map some

theorem mem_options (p : List (Fin 7 × Fin 7)) (r : Overlap) (H : Covers p r) (k : Fin 7) :
    r k∈options p k := by
  unfold options
  cases eq : p.find? (fun x => x.1 == k) with
  | none => cases qr : r k <;> simp [List.mem_finRange]
  | some q =>
    have ok := List.find?_some (p:=fun x : Fin 7 × Fin 7 => x.1 == k) (a:=q) eq
    have val : q.1=k := beq_iff_eq.mp ok
    simpa only [List.mem_singleton,← val] using H q (List.mem_of_find?_eq_some eq)

def assignment (l : List (Option (Fin 7))) : Overlap := fun k => l[k.val]?.join

theorem assigned (r : Overlap) : assignment (List.ofFn r)=r := by
  funext k
  simp only [assignment,List.getElem?_ofFn,dif_pos k.isLt,Option.join_some]

def injectiveSome (r : Overlap) : Bool := decide (∀ (i j : Fin 7),
  (r i).isSome=true → r i=r j → i=j)

theorem injectiveSome_of_exact {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B) :
    injectiveSome r = true := by
  apply decide_eq_true
  intro i j a h
  cases eq : r i with
  | none => simp [eq] at a
  | some k =>
    exact B.injective (((E _ _).mp eq).trans ((E _ _).mp (h.symm.trans eq)).symm)

def completions (p : List (Fin 7 × Fin 7)) : List (List (Option (Fin 7))) :=
  ((List.ofFn (options p)).sections).filter (fun l => injectiveSome (assignment l))

theorem mem_completions {n : ℕ} (A B : Fin 7 ↪ Fin n) (r : Overlap) (E : Exact r A B)
    (p : List (Fin 7 × Fin 7)) (H : Covers p r) : List.ofFn r ∈ completions p := by
  apply List.mem_filter.mpr
  refine ⟨List.mem_sections.mpr ?_,?_⟩
  · rw [List.forall₂_iff_get]
    refine ⟨by simp,?_⟩
    intro i hi hj
    let j : Fin 7 := ⟨i,by simpa only [List.length_ofFn] using hi⟩
    simpa only [List.get_eq_getElem,List.getElem_ofFn] using mem_options p r H j
  · rw [assigned]
    exact injectiveSome_of_exact A B r E

end Levine.SevenProduct
