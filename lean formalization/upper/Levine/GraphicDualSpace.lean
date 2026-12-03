import Levine.GraphicMinorDual

/-! At every nonpivot edge the systematic dual has one free bit. Its
values on the primal pivots are exactly the transpose of the primal
matrix applied to these bits. Thus the dual rows tested by the Fano
screen generate all and only the words perpendicular to every primal row. -/

namespace Levine.GraphicMinor.Dual

open Anchor
open CutSpace (Point)
open scoped BigOperators Classical

abbrev Chord {m : ℕ} (piv : Fin m ↪ Point) := {v : Point // v ∉ Set.range piv}

private theorem split_sum {m : ℕ} {M : Type*} [AddCommMonoid M] (piv : Fin m ↪ Point) (f : Point → M) :
    (∑ v, f v) = (∑ t, f (piv t)) + ∑ q : Chord piv, f q.val := by
  letI : Fintype (Set.range piv) := Subtype.fintype fun v : Point => v ∈ Set.range piv
  let e := Equiv.ofInjective piv piv.injective
  have h := Fintype.sum_subtype_add_sum_subtype (fun v => v ∈ Set.range piv) f
  have h' := Equiv.sum_comp e (fun x : Set.range piv => f x.val)
  rw [h.symm]
  exact congrArg (fun z => z + ∑ q : Chord piv, f q.val) h'.symm

/-- The scalar product with a systematic row separates its single
primal pivot from the free nonpivot coordinates. -/
theorem row_pairing {m : ℕ} (piv : Fin m ↪ Point) (row : Fin m → Point → Bit)
    (sys : ∀ t a, row t (piv a) = if t = a then 1 else 0) (z : Point → Bit) (t : Fin m) :
    (∑ v, row t v * z v) = z (piv t) + ∑ q : Chord piv, row t q.val * z q.val := by
  rw [split_sum piv]
  simp [sys, ite_mul]

/-- A word is perpendicular to every primal row precisely when it is
the linear combination of the systematic dual rows with coefficients
read off at its own nonpivot coordinates. -/
theorem exact_dual {m : ℕ} (piv : Fin m ↪ Point) (row : Fin m → Point → Bit)
    (sys : ∀ t a, row t (piv a) = if t = a then 1 else 0) (z : Point → Bit) :
    (∀ t, (∑ v, row t v * z v) = 0) ↔
      ∀ v, z v = ∑ q : Chord piv, z q.val * dualValue piv row q.val v := by
  have atPivot (t : Fin m) : (∑ q : Chord piv, z q.val * dualValue piv row q.val (piv t)) =
      ∑ q : Chord piv, row t q.val * z q.val := by simp only [dual_pivot, mul_comm]
  have atChord (v : Chord piv) : (∑ q : Chord piv, z q.val * dualValue piv row q.val v.val) = z v.val := by
    have cell (q : Chord piv) : dualValue piv row q.val v.val = if q=v then 1 else 0 := by
      have hp : ¬∃ t, piv t = v.val := v.property
      simp only [dualValue, dif_neg hp, Subtype.val_inj]
    simp [cell, mul_ite]
  constructor
  · intro h v
    by_cases hp : v ∈ Set.range piv
    · obtain ⟨t, rfl⟩ := hp
      rw [atPivot]
      have hz := h t
      rw [row_pairing piv row sys] at hz
      exact (by decide : ∀ a b : Bit, a+b=0 → a=b) _ _ hz
    · exact (atChord ⟨v,hp⟩).symm
  · intro h t
    rw [row_pairing piv row sys, h (piv t), atPivot]
    exact (by decide : ∀ a : Bit, a+a=0) _

end Levine.GraphicMinor.Dual
