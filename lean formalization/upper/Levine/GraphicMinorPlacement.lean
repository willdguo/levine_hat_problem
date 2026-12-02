import Levine.GraphicMinor

/-! Identifying the two endpoint labels of one more pivot can move at
most one label that was previously fixed. After processing `k` pivots,
all differences between labels and their roots occur at at most `k`
labels. This supplies the placement lemma in every dimension. -/

namespace Levine.GraphicMinor

open Anchor
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)

/-- A map can contract every pair in a list while moving at most one
vertex per pair. No graph simplicity or independence is needed. -/
theorem contract {V : Type*} (edges : List (V × V)) :
    ∃ (root : V → V) (s : Finset V), s.card ≤ edges.length ∧
      (∀ e ∈ edges, root e.1 = root e.2) ∧ ∀ x ∉ s, root x = x := by
  classical
  induction edges with
  | nil => exact ⟨id, ∅, by simp, by simp, by simp⟩
  | cons e edges ih =>
    obtain ⟨r, s, size, same, fixed⟩ := ih
    let merge (y : V) := if y = r e.1 then r e.2 else y
    refine ⟨merge ∘ r, insert (r e.1) s, ?_, ?_, ?_⟩
    · exact (Finset.card_insert_le _ _).trans (by simpa using Nat.add_le_add_right size 1)
    · intro f hf
      rcases List.mem_cons.mp hf with rfl | old
      · simp [merge]
      · exact congrArg merge (same _ old)
    · intro x hx
      simp only [Finset.mem_insert, not_or] at hx
      simp only [Function.comp_apply, fixed x hx.2, merge, if_neg hx.1]

/-- There is a valid root and list of labels for every placement, in
every dimension. -/
theorem all_placements {k : ℕ} (start : Fin k → Cube k) : LabelCertificate start := by
  classical
  let edge (t : Fin k) := (start t, start t + coordinate t)
  obtain ⟨root, s, size, same, fixed⟩ := contract (List.ofFn edge)
  have size' : Fintype.card s ≤ k := by simpa using size
  let index (x : s) : Fin k := (Fintype.equivFin s x).castLE size'
  have hi : Function.Injective index := by
    intro x y he
    apply (Fintype.equivFin s).injective
    exact Fin.ext (congrArg (fun z : Fin k => z.val) he)
  let label (x : s) := x.val + root x.val
  let b := Function.extend index label (fun _ => (0 : Cube k))
  refine ⟨root, b, fun t => same (edge t) (List.mem_ofFn.mpr ⟨t, rfl⟩), fun x => ?_⟩
  by_cases hx : x ∈ s
  · exact Or.inr ⟨index ⟨x, hx⟩, (hi.extend_apply label _ ⟨x, hx⟩).symm⟩
  · apply Or.inl
    rw [fixed x hx]
    funext t
    exact (by decide : ∀ z : Bit, z+z=0) (x t)

/-- Every systematic row minor of an actual physical cut space is
contained in the differences among zero and a basis of its row space. -/
theorem axes {n m k : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin k ↪ Fin m) :
    ∃ c : Module.Basis (Fin k) Bit (Cube k), ∀ v, pair c (fun t => (b (select t)).val v) :=
  physical_minor i j piv (determines_of_systematic i j piv b sys) select
    (fun t => (b (select t)).val) (fun t => (b (select t)).property)
    (fun t a => sys (select t) a) all_placements

end Levine.GraphicMinor
