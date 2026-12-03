import Levine.Anchor
import Mathlib.Algebra.Group.Pointwise.Set.Basic

/-! When a set of physical edges crosses every binary cut an even
number of times, its edges can be oriented to give zero total gradient
for every integer coloring of the hats. The directions are fixed before
the coloring is chosen. The proof splices two edges incident to the same
hat and also allows repeated edges. -/

namespace Levine.PhysicalCycleSigns

open Anchor
open scoped Pointwise

variable {α : Type*}

abbrev Flux (α : Type*) := (α → ℤ) → ℤ

def flow (e : α × α) : Flux α := fun x => x e.1 - x e.2

def choices (e : α × α) : Set (Flux α) := {flow e, -flow e}

def totals (es : List (α × α)) : Set (Flux α) := (es.map choices).sum

def Closed (es : List (α × α)) : Prop :=
  ∀ x : α → Bit, (es.map fun e => x e.1 + x e.2).sum = 0

private theorem totals_cons (e : α × α) (es : List (α × α)) :
    totals (e :: es) = choices e + totals es := by simp [totals]

private theorem totals_perm {l m : List (α × α)} (p : l.Perm m) : totals l = totals m :=
  (p.map choices).sum_eq

private theorem closed_perm {l m : List (α × α)} (p : l.Perm m) (h : Closed l) : Closed m :=
  fun x => ((p.map (fun e => x e.1 + x e.2)).sum_eq).symm.trans (h x)

private theorem reverse_choice {e : α × α} : choices e.swap = choices e := by
  have eq : flow e.swap = -flow e := by funext x; simp [flow]
  ext y
  simp only [choices, eq, neg_neg, Set.mem_insert_iff, Set.mem_singleton_iff, or_comm]

private theorem splice (a b c : α) : choices (b,c) ⊆ choices (a,b) + choices (a,c) := by
  rintro f (h | h)
  · subst f
    exact Set.mem_add.mpr ⟨-flow (a,b), by simp [choices], flow (a,c), by simp [choices],
      by ext x; simp [flow]⟩
  · have eq : f = -flow (b,c) := h
    subst f
    exact Set.mem_add.mpr ⟨flow (a,b), by simp [choices], -flow (a,c), by simp [choices],
      by ext x; simp [flow]⟩

private theorem splice_closed (a b c : α) (es : List (α × α)) (h : Closed ((a,b)::(a,c)::es)) :
    Closed ((b,c)::es) := by
  intro x
  have hb : x a + x a = 0 := (by decide : ∀ t : Bit, t+t=0) _
  have eq : (x a+x b)+(x a+x c) = x b+x c := by
    calc _ = (x a+x a)+(x b+x c) := by abel
         _ = _ := by rw [hb, zero_add]
  have all := h x
  simp only [List.map_cons,List.sum_cons] at all ⊢
  simpa only [← add_assoc, eq] using all

private theorem lift_splice (a b c : α) (es : List (α × α))
    (h : (0 : Flux α) ∈ totals ((b,c)::es)) : (0 : Flux α) ∈ totals ((a,b)::(a,c)::es) := by
  rw [totals_cons] at h
  obtain ⟨u,hu,v,hv,add⟩ := Set.mem_add.mp h
  rw [totals_cons, totals_cons, ← add_assoc]
  exact Set.mem_add.mpr ⟨u, splice a b c hu, v, hv, add⟩

private theorem every_even (es : List (α × α)) (closed : Closed es) :
    (0 : Flux α) ∈ totals es := by
  classical
  match es with
  | [] => simp [totals]
  | (a,b)::rest =>
    by_cases loop : a = b
    · subst b
      have binary : ∀ z : Bit, z+z=0 := by decide
      have tail : Closed rest := by
        intro x
        simpa only [List.map_cons, List.sum_cons, binary, zero_add] using closed x
      have atZero : flow (a,a) = 0 := by ext x; simp [flow]
      rw [totals_cons]
      exact Set.mem_add.mpr ⟨0, by simp [choices, atZero], 0, every_even rest tail, zero_add _⟩
    · have adj : ∃ e ∈ rest, a = e.1 ∨ a = e.2 := by
        by_contra! missing
        let mark (t : α) : Bit := if a=t then 1 else 0
        have zero : (rest.map fun e => mark e.1 + mark e.2).sum = 0 := by
          apply List.sum_eq_zero
          intro z hz
          obtain ⟨e,he,rfl⟩ := List.mem_map.mp hz
          simp [mark, (missing e he).1, (missing e he).2]
        have eq := closed mark
        simp [mark, loop, zero, List.sum_cons] at eq
      obtain ⟨e,he,touch⟩ := adj
      let tail := rest.erase e
      have perm : ((a,b)::rest).Perm ((a,b)::e::tail) :=
        (List.perm_cons_erase he).cons _
      have c := closed_perm perm closed
      rw [totals_perm perm]
      have short : tail.length < rest.length := by
        have len := perm.length_eq
        simp only [List.length_cons] at len
        omega
      obtain ⟨u,v⟩ := e
      change a=u ∨ a=v at touch
      rcases touch with left | right
      · subst u
        exact lift_splice a b v tail (every_even ((b,v)::tail) (splice_closed a b v tail c))
      · subst v
        have reverseClosed : Closed ((a,b)::(a,u)::tail) := by
          intro x
          simpa only [List.map_cons, List.sum_cons, add_comm (x u) (x a)] using c x
        have result := lift_splice a b u tail
          (every_even ((b,u)::tail) (splice_closed a b u tail reverseClosed))
        simp only [totals_cons] at result ⊢
        exact (show choices (a,u) = choices (u,a) from @reverse_choice α (u,a)) ▸ result
termination_by es.length
decreasing_by all_goals simp_all

private theorem select {ι : Type*} [DecidableEq ι] (edges : ι → α × α) (s : List ι) (nd : s.Nodup)
    (z : Flux α) (cover : z ∈ totals (s.map edges)) :
    ∃ flip : ι → Bool, z = (s.map (fun t => if flip t then -flow (edges t) else flow (edges t))).sum := by
  induction s generalizing z with
  | nil => exact ⟨fun _ => false, by simpa [totals] using cover⟩
  | cons t ts ih =>
    rw [List.map_cons, totals_cons] at cover
    obtain ⟨a,ha,b,hb,eq⟩ := Set.mem_add.mp cover
    obtain ⟨flip,agrees⟩ := ih (List.nodup_cons.mp nd).2 b hb
    have chosen : ∃ f : Bool, a = if f then -flow (edges t) else flow (edges t) := by
      rcases ha with h | h
      · exact ⟨false,h⟩
      · exact ⟨true,h⟩
    obtain ⟨f,hf⟩ := chosen
    let g (u : ι) := if u=t then f else flip u
    have old : ts.map (fun u => if g u then -flow (edges u) else flow (edges u)) =
        ts.map (fun u => if flip u then -flow (edges u) else flow (edges u)) := by
      apply List.map_congr_left
      intro u hu
      have ne : u≠t := fun eq => (List.nodup_cons.mp nd).1 (eq ▸ hu)
      simp [g,ne]
    exact ⟨g, by rw [List.map_cons, List.sum_cons, old, ← agrees, ← eq]; simp [g,hf]⟩

/-- Each oriented edge sign works simultaneously for all integer
colorings. Distinct slots may have identical physical endpoints. -/
theorem signed {ι : Type*} [DecidableEq ι] (edges : ι → α × α) (s : List ι)
    (nd : s.Nodup) (closed : Closed (s.map edges)) :
    ∃ flip : ι → Bool, ∀ x : α → ℤ,
      (s.map (fun t => if flip t then -flow (edges t) x else flow (edges t) x)).sum = 0 := by
  obtain ⟨flip, eq⟩ := select edges s nd 0 (every_even _ closed)
  refine ⟨flip, fun x => ?_⟩
  have eval (l : List (Flux α)) : l.sum x = (l.map (fun f => f x)).sum := by
    induction l with
    | nil => rfl
    | cons a l ih => simp only [List.sum_cons,List.map_cons,Pi.add_apply,ih]
  have h := congrFun eq.symm x
  rw [eval] at h
  simpa only [List.map_map, Function.comp_def, ite_apply, Pi.neg_apply, Pi.zero_apply] using h

end Levine.PhysicalCycleSigns
