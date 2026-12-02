import Levine.GraphicSystematic

/-! The pair-label condition on a full basis characterizes the labeled
binary cut spaces of finite graphs. The forward implication applies the
systematic minor theorem to all rows. The reverse implication uses the
labels themselves as the physical vertices. -/

namespace Levine.GraphicMinor

open Anchor
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)

theorem graphical_iff (S : Submodule Bit (Point → Bit)) :
    (∃ n, ∃ i j : Point → Fin n, LinearMap.range (cutMap i j) = S) ↔
      ∃ m, ∃ b : Module.Basis (Fin m) Bit S, ∃ c : Module.Basis (Fin m) Bit (Cube m),
        ∀ v, pair c (fun t => (b t).val v) := by
  constructor
  · rintro ⟨n, i, j, rfl⟩
    obtain ⟨m, piv, b, sys⟩ := systematic (LinearMap.range (cutMap i j))
    obtain ⟨c, h⟩ := axes i j piv b sys (Function.Embedding.refl _)
    exact ⟨m, b, c, h⟩
  · rintro ⟨m, b, c, h⟩
    obtain ⟨i, j, eq⟩ := realize S b c h
    exact ⟨m+1, i, j, eq⟩

/-- The criterion applies to any supplied basis of the space. Changing
that basis changes all column labels by the same invertible linear map. -/
theorem fixed_basis_iff {m : ℕ} (S : Submodule Bit (Point → Bit)) (b : Module.Basis (Fin m) Bit S) :
    (∃ n, ∃ i j : Point → Fin n, LinearMap.range (cutMap i j) = S) ↔
      ∃ c : Module.Basis (Fin m) Bit (Cube m), ∀ v, pair c (fun t => (b t).val v) := by
  constructor
  · intro actual
    obtain ⟨d, old, c, fits⟩ := (graphical_iff S).mp actual
    have dim : d=m := by
      calc
        d = Module.finrank Bit S := by simpa using (Module.finrank_eq_card_basis old).symm
        _ = m := by simpa using Module.finrank_eq_card_basis b
    subst d
    let before : Cube m ≃ₗ[Bit] Module.Dual Bit S := old.constr Bit
    let after : Cube m ≃ₗ[Bit] Module.Dual Bit S := b.constr Bit
    let E := before.trans after.symm
    let ev (v : Point) : Module.Dual Bit S := (LinearMap.proj v).comp S.subtype
    have fromOld (v : Point) : before (fun t => (old t).val v) = ev v := by
      apply old.ext
      intro t
      exact old.constr_basis Bit _ t
    have fromNew (v : Point) : after (fun t => (b t).val v) = ev v := by
      apply b.ext
      intro t
      exact b.constr_basis Bit _ t
    have converted (v : Point) : E (fun t => (old t).val v) = fun t => (b t).val v := by
      change after.symm (before _) = _
      rw [fromOld, ← fromNew, LinearEquiv.symm_apply_apply]
    have atoms (x : Cube m) (hx : atom c x) : atom (c.map E) (E x) := by
      rcases hx with rfl | ⟨j, rfl⟩
      · exact Or.inl E.map_zero
      · exact Or.inr ⟨j, rfl⟩
    refine ⟨c.map E, fun v => ?_⟩
    obtain ⟨x, y, hx, hy, h⟩ := fits v
    exact ⟨E x, E y, atoms _ hx, atoms _ hy, (E.map_add x y).symm.trans ((congrArg E h).trans (converted v))⟩
  · rintro ⟨c, fits⟩
    exact (graphical_iff S).mpr ⟨m, b, c, fits⟩

end Levine.GraphicMinor
