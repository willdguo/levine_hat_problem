import Levine.GraphicMinorPlacement

/-! The three- and four-axis tests apply to any choice of systematic
pivots in an actual physical cut space. In three axes, at least one
nonzero word is missing. In four axes, all physical patterns occur among
the pairwise sums of zero and four basis vectors. -/

namespace Levine.GraphicMinor

open Anchor
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)

theorem pair_iff {k : ℕ} (b : Fin k → Cube k) (z : Cube k) :
    pair b z ↔ z = 0 ∨ (∃ i, z = b i) ∨ ∃ i j, z = b i + b j := by
  constructor
  · rintro ⟨x, y, hx, hy, rfl⟩
    rcases hx with rfl | ⟨i, rfl⟩ <;> rcases hy with rfl | ⟨j, rfl⟩
    · exact Or.inl (zero_add _)
    · exact Or.inr (Or.inl ⟨j, zero_add _⟩)
    · exact Or.inr (Or.inl ⟨i, add_zero _⟩)
    · exact Or.inr (Or.inr ⟨i, j, rfl⟩)
  · rintro (rfl | ⟨i, rfl⟩ | ⟨i, j, rfl⟩)
    · exact ⟨0, 0, Or.inl rfl, Or.inl rfl, zero_add _⟩
    · exact ⟨b i, 0, Or.inr ⟨i, rfl⟩, Or.inl rfl, add_zero _⟩
    · exact ⟨b i, b j, Or.inr ⟨i, rfl⟩, Or.inr ⟨j, rfl⟩, rfl⟩

theorem three_axes {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 3 ↪ Fin m) :
    ∃ c : Module.Basis (Fin 3) Bit (Cube 3), ∀ v, pair c (fun t => (b (select t)).val v) :=
  axes i j piv b sys select

theorem four_axes {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 4 ↪ Fin m) :
    ∃ c : Module.Basis (Fin 4) Bit (Cube 4), ∀ v, pair c (fun t => (b (select t)).val v) :=
  axes i j piv b sys select

private theorem pair_map {k : ℕ} (e : Cube k ≃ₗ[Bit] Cube k) (b : Fin k → Cube k)
    (z : Cube k) (h : pair b z) : pair (fun j => e (b j)) (e z) := by
  have ma (x : Cube k) (hx : atom b x) : atom (fun j => e (b j)) (e x) := by
    rcases hx with rfl | ⟨j, rfl⟩
    · exact Or.inl e.map_zero
    · exact Or.inr ⟨j, rfl⟩
  obtain ⟨u, v, hu, hv, rfl⟩ := h
  exact ⟨e u, e v, ma _ hu, ma _ hv, (e.map_add _ _).symm⟩

private def missing : Cube 3 := coordinate 0 + coordinate 1 + coordinate 2

private theorem standard_missing : ¬pair coordinate missing := by
  intro h
  rcases (pair_iff _ _).mp h with eq | ⟨a, eq⟩ | ⟨a, b, eq⟩
  · exact (by decide : missing ≠ 0) eq
  · exact (by decide : ∀ a : Fin 3, missing ≠ coordinate a) a eq
  · exact (by decide : ∀ a b : Fin 3, missing ≠ coordinate a + coordinate b) a b eq

theorem missing_basis_sum (b : Module.Basis (Fin 3) Bit (Cube 3)) :
    ¬pair b (b 0 + b 1 + b 2) := by
  intro h
  have at_axis (a : Fin 3) : b.equivFun (b a) = coordinate a := by
    funext t
    simp [Module.Basis.equivFun_self, coordinate, Pi.single_apply, eq_comm]
  have hm := pair_map b.equivFun _ _ h
  apply standard_missing
  simpa only [map_add, at_axis, missing] using hm

/-- A graphic systematic minor cannot exhibit all seven nonzero binary
patterns on three selected rows. -/
theorem primal_fano {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 3 ↪ Fin m) :
    ∃ z : Cube 3, z ≠ 0 ∧ ∀ v, (fun t => (b (select t)).val v) ≠ z := by
  obtain ⟨c, edges⟩ := three_axes i j piv b sys select
  let z := c 0 + c 1 + c 2
  have absent : ¬pair c z := missing_basis_sum c
  refine ⟨z, ?_, ?_⟩
  · intro eq
    exact absent ((pair_iff c z).mpr (Or.inl eq))
  · intro v eq
    exact absent (eq ▸ edges v)

end Levine.GraphicMinor
