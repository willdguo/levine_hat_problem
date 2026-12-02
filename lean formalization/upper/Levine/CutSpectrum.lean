import Levine.WeightedCuts
import Levine.Quotient.Transform
import Mathlib.FieldTheory.Finiteness

/-! Fourier tests for the physical cut-space census. A test may bound
each coefficient by any certified upper bound on the corresponding
annihilating character. A high decoder forces their sum to be large. -/

namespace Levine.CutSpectrum

open Anchor CutSpace FiniteGame QuotientBridge Finset
open Quotient (character character_add)
open scoped BigOperators Classical
noncomputable section

variable {V : Type*} [AddCommGroup V] [Module Bit V] [Fintype V]

local instance dualFintype : Fintype (V →ₗ[Bit] Bit) := by
  letI : Finite (V →ₗ[Bit] Bit) := Finite.of_injective
    (fun φ : V →ₗ[Bit] Bit => (φ : V → Bit)) DFunLike.coe_injective
  exact Fintype.ofFinite _

def coefficient (f : V → ℤ) (φ : V →ₗ[Bit] Bit) : ℤ :=
  ∑ x, character (φ x) * f x

private theorem characters (S : Submodule Bit V) (x : V) :
    (∑ φ : S.dualAnnihilator, character (φ.val x)) =
      if x∈S then (Fintype.card S.dualAnnihilator : ℤ) else 0 := by
  by_cases hx : x∈S
  · have hz (φ : S.dualAnnihilator) : φ.val x=0 := (S.mem_dualAnnihilator _).mp φ.2 x hx
    simp [hx,hz]
  · rw [if_neg hx]
    have hn := mt (Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff S x).mp hx
    push_neg at hn
    obtain ⟨a,ha,ne⟩ := hn
    let b : S.dualAnnihilator := ⟨a,ha⟩
    have h := Equiv.sum_comp (Equiv.addLeft b) (fun φ : S.dualAnnihilator => character (φ.val x))
    have minus : character (b.val x) = -1 := by simp [b,character,ne]
    change (∑ φ : S.dualAnnihilator, character ((b+φ).val x))=_ at h
    simp only [Submodule.coe_add,LinearMap.add_apply,character_add,minus,neg_one_mul,sum_neg_distrib] at h
    omega

theorem sum_annihilator (S : Submodule Bit V) (f : V → ℤ) :
    (∑ φ : S.dualAnnihilator, coefficient f φ.val) =
      (Fintype.card S.dualAnnihilator : ℤ)*∑ x : S, f x.val := by
  unfold coefficient
  rw [sum_comm]
  simp_rw [←Finset.sum_mul,characters]
  let N := (Fintype.card S.dualAnnihilator : ℤ)
  have h := Fintype.sum_subtype_add_sum_subtype (fun x : V => x∈S)
    (fun x => (if x∈S then N else 0)*f x)
  have i (x : {x : V // x∈S}) : (if x.val∈S then N else 0)=N := if_pos x.2
  have o (x : {x : V // x∉S}) : (if x.val∈S then N else 0)=0 := if_neg x.2
  simpa only [i,o,zero_mul,sum_const_zero,add_zero,Finset.mul_sum,N] using h.symm

theorem mean_test (S : Submodule Bit V) (f : V → ℤ) (a b : ℤ) :
    a*(Fintype.card S : ℤ) < b*∑ x : S, f x.val ↔
      a*(Fintype.card V : ℤ) < b*∑ φ : S.dualAnnihilator, coefficient f φ.val := by
  rw [sum_annihilator]
  have cardProd : Fintype.card S.dualAnnihilator * Fintype.card S = Fintype.card V := by
    rw [Module.card_eq_pow_finrank (K:=Bit) (V:=S.dualAnnihilator),
      Module.card_eq_pow_finrank (K:=Bit) (V:=S),←pow_add,add_comm,
      Subspace.finrank_add_finrank_dualAnnihilator_eq,Module.card_eq_pow_finrank (K:=Bit) (V:=V)]
  have card : (Fintype.card V : ℤ) = (Fintype.card S.dualAnnihilator : ℤ)*Fintype.card S := by
    exact_mod_cast cardProd.symm
  rw [card]
  have pos : (0 : ℤ)<Fintype.card S.dualAnnihilator := Int.natCast_pos.mpr Fintype.card_pos
  constructor
  · intro h
    linarith only [mul_lt_mul_of_pos_left h pos]
  · intro h
    apply (mul_lt_mul_iff_right₀ pos).mp
    linarith only [h]

/-- A Fourier upper bound on a physical cut space applies to all
decoders on those hats and on any additional independent hats. -/
theorem high_requires_spectrum {n : ℕ} (w : Point → ℕ) (pos : ∃ t, 0<w t)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f)
    (cap : (Point → Bool) → ℤ)
    (upper : ∀ x a b, WeightedCuts.hitsAt w i j x a-WeightedCuts.hitsAt w i j x b ≤ cap (active i j x)) :
    16*(∑ t, (w t : ℤ))*(Fintype.card (Point → Bit) : ℤ) <
      5*∑ φ : (LinearMap.range (cutMap i j)).dualAnnihilator,
        coefficient (fun c => cap (bits c)) φ.val := by
  apply (mean_test _ _ _ _).mp
  have h := WeightedCuts.cut_space_screen w pos i j f high cap upper
  let S := LinearMap.range (cutMap i j)
  have move (a b : Fintype ↥S) :
      (∑ x ∈ @univ ↥S a, cap (bits x.val))=(∑ x ∈ @univ ↥S b, cap (bits x.val)) := by
    cases Subsingleton.elim a b
    rfl
  have eq : QuotientBridge.rangeSum (cutMap i j) (fun c => cap (bits c)) =
      (∑ x ∈ @univ ↥S (Subtype.fintype (fun u => u∈S)), cap (bits x.val)) := by
    unfold QuotientBridge.rangeSum
    exact move _ _
  rw [eq] at h
  simpa only [←Nat.card_eq_fintype_card,mul_right_comm] using h

end
end Levine.CutSpectrum
