import Levine.Certificates
import Levine.Physical
import Mathlib.Logic.Equiv.Prod
import Mathlib.Logic.Equiv.Set

/-! Restricting an arbitrary selector to the hats of a labelled graph.
Hats outside the graph may affect its label. Integrating those hats out
gives the same probability distribution for every score evaluated on
that label. -/

namespace Levine.ObservedHats

open Certificate FiniteGame Finset
open scoped BigOperators

abbrev Hidden {m n : ℕ} (e : Fin m ↪ Fin n) := {k : Fin n // k ∉ Set.range e} → Bool

noncomputable def split {m n : ℕ} (e : Fin m ↪ Fin n) : Word n ≃ Word m × Hidden e := by
  classical
  exact (Equiv.piEquivPiSubtypeProd (fun k ↦ k ∈ Set.range e) (fun _ ↦ Bool)).trans
    (((Equiv.ofInjective e e.injective).symm.arrowCongr (Equiv.refl Bool)).prodCongr (Equiv.refl _))

theorem split_fst {m n : ℕ} (e : Fin m ↪ Fin n) (x : Word n) :
    (split e x).1 = fun j ↦ x (e j) := rfl

theorem uniform_total {X : Type*} [Fintype X] [Nonempty X] :
    (∑ _x : X, (Fintype.card X : ℚ)⁻¹) = 1 := by
  simp [Fintype.card_ne_zero]

noncomputable def law {m n : ℕ} {R : Type*} [Fintype R] (e : Fin m ↪ Fin n)
    (r : Word n → R) : Decoder (Word m) R ℚ := by
  classical
  exact Decoder.ofHidden (fun _ : Hidden e ↦ (Fintype.card (Hidden e) : ℚ)⁻¹)
    (fun _ ↦ by positivity) uniform_total (fun x h ↦ r ((split e).symm (x,h)))

theorem expectation_law {m n : ℕ} {R : Type*} [Fintype R] (e : Fin m ↪ Fin n)
    (r : Word n → R) (f : Word m → R → ℚ) :
    expectation (fun _ ↦ (wordCount m : ℚ)⁻¹) (law e r) f =
      (wordCount n : ℚ)⁻¹ * ∑ x : Word n, f (fun j ↦ x (e j)) (r x) := by
  classical
  have hc : wordCount n = wordCount m * Fintype.card (Hidden e) := by
    simpa [wordCount, Fintype.card_prod] using Fintype.card_congr (split e)
  have he : (∑ x : Word n, f (fun j ↦ x (e j)) (r x)) =
      ∑ a : Word m, ∑ h : Hidden e, f a (r ((split e).symm (a,h))) := by
    rw [← Fintype.sum_prod_type']
    apply Fintype.sum_equiv (split e)
    intro x
    change f (fun j ↦ x (e j)) (r x) = f (fun j ↦ x (e j)) (r ((split e).symm (split e x)))
    rw [Equiv.symm_apply_apply]
  rw [he, hc, Nat.cast_mul, mul_inv_rev, law, expectation_ofHidden]
  simp only [Finset.mul_sum]
  apply sum_congr rfl
  intro a _
  apply sum_congr rfl
  intro h _
  ring

end Levine.ObservedHats
