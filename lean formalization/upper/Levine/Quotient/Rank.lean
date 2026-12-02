import Levine.Quotient.Distances
import Mathlib.FieldTheory.Finiteness

/-! The quotient rank cutoff follows from the spectrum of the actual
leader distance. A subspace of dimension at least nine has at most four
annihilating characters, including the trivial one. -/

namespace Levine.Quotient

open Levine.Anchor Finset
open scoped BigOperators Classical

private def unitVector (i : Fin 11) : Q := fun j => if i = j then 1 else 0

private theorem dual_apply (φ : Q →ₗ[Bit] Bit) (q : Q) :
    dot (fun i => φ (unitVector i)) q = φ q := by
  have hs : ∑ i, q i • unitVector i = q := by
    ext j
    simp [Finset.sum_apply, Pi.smul_apply, unitVector, smul_eq_mul, mul_ite]
  calc
    _ = ∑ i, φ (q i • unitVector i) := by simp [dot, mul_comm, smul_eq_mul]
    _ = _ := by rw [← map_sum, hs]

private def dualCoefficient (φ : Q →ₗ[Bit] Bit) : ℤ :=
  ∑ q, character (φ q) * leader q

private theorem dual_lower (φ : Q →ₗ[Bit] Bit) : -248 ≤ dualCoefficient φ := by
  simpa only [coefficient, dual_apply, dualCoefficient] using
    coefficient_lower (fun i => φ (unitVector i))

private noncomputable instance : Fintype (Q →ₗ[Bit] Bit) := by
  letI : Finite (Q →ₗ[Bit] Bit) :=
    Finite.of_injective (fun φ : Q →ₗ[Bit] Bit => (φ : Q → Bit)) DFunLike.coe_injective
  exact Fintype.ofFinite _

private theorem character_sum (W : Submodule Bit Q) (q : Q) :
    (∑ φ : W.dualAnnihilator, character (φ.1 q)) =
      if q ∈ W then (Fintype.card W.dualAnnihilator : ℤ) else 0 := by
  classical
  by_cases hq : q ∈ W
  · have hz (φ : W.dualAnnihilator) : φ.1 q = 0 := (W.mem_dualAnnihilator _).mp φ.2 q hq
    simp [hq, hz]
  · rw [if_neg hq]
    have hn := mt (Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff W q).mp hq
    push_neg at hn
    obtain ⟨b, hb, hq'⟩ := hn
    let c : W.dualAnnihilator := ⟨b, hb⟩
    have hs : (∑ φ : W.dualAnnihilator, character ((c+φ).1 q)) =
        ∑ φ : W.dualAnnihilator, character (φ.1 q) :=
      Equiv.sum_comp (Equiv.addLeft c) (fun φ : W.dualAnnihilator => character (φ.1 q))
    have hc : character (c.1 q) = -1 := by simp [c, character, hq']
    simp only [Submodule.coe_add, LinearMap.add_apply, character_add, hc, neg_one_mul,
      Finset.sum_neg_distrib] at hs
    omega

private theorem dual_sum_identity (W : Submodule Bit Q) :
    ∑ φ : W.dualAnnihilator, dualCoefficient φ.1 =
      (Fintype.card W.dualAnnihilator : ℤ) * ∑ q : W, leader q.1 := by
  classical
  unfold dualCoefficient
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, character_sum]
  let N := (Fintype.card W.dualAnnihilator : ℤ)
  have h := Fintype.sum_subtype_add_sum_subtype (fun q : Q => q ∈ W)
    (fun q => (if q ∈ W then N else 0) * leader q)
  have hp (q : {q : Q // q ∈ W}) : (if q.1 ∈ W then N else 0) = N := if_pos q.2
  have hn (q : {q : Q // q ∉ W}) : (if q.1 ∈ W then N else 0) = 0 := if_neg q.2
  simpa only [hp, hn, zero_mul, Finset.sum_const_zero,
    add_zero, Finset.mul_sum, N] using h.symm

/-- A quotient image with mean distance strictly below 7/2 has dimension
at most eight. The statement ranges over every binary subspace. -/
theorem rank_le_eight (W : Submodule Bit Q)
    (hmean : 2 * (∑ q : W, leader q.1) < 7 * (Fintype.card W : ℤ)) :
    Module.finrank Bit W ≤ 8 := by
  classical
  by_contra! hrank
  have hdim := Subspace.finrank_add_finrank_dualAnnihilator_eq W
  have hQ : Module.finrank Bit Q = 11 := by simp [Q, Cube]
  have han : Module.finrank Bit W.dualAnnihilator ≤ 2 := by omega
  have hbit : Fintype.card Bit = 2 := by decide
  have hcardW := Module.card_eq_pow_finrank (K := Bit) (V := W)
  have hcardA := Module.card_eq_pow_finrank (K := Bit) (V := W.dualAnnihilator)
  rw [hbit] at hcardW hcardA
  have hle : Fintype.card W.dualAnnihilator ≤ 4 := by
    rw [hcardA]
    exact Nat.pow_le_pow_right (by decide) han
  have hprod : Fintype.card W.dualAnnihilator * Fintype.card W = 2048 := by
    rw [hcardA, hcardW, ← pow_add, add_comm, hdim, hQ]
    decide
  have hz : dualCoefficient 0 = 8120 := by simpa [dualCoefficient] using sum_leader
  have per (φ : W.dualAnnihilator) :
      (if φ = 0 then (8368 : ℤ) else 0) - 248 ≤ dualCoefficient φ.1 := by
    by_cases h : φ = 0
    · subst φ
      simp [hz]
    · simpa [h] using dual_lower φ.1
  have hl := Finset.sum_le_sum (s := (Finset.univ : Finset W.dualAnnihilator))
    (fun φ _ => per φ)
  have hzsum : (∑ φ : W.dualAnnihilator, if φ = 0 then (8368 : ℤ) else 0) = 8368 := by simp
  rw [dual_sum_identity, Finset.sum_sub_distrib, hzsum] at hl
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hl
  have hzpos : (0 : ℤ) < Fintype.card W.dualAnnihilator := Int.natCast_pos.mpr Fintype.card_pos
  have h' := mul_lt_mul_of_pos_left hmean hzpos
  have hp : (Fintype.card W.dualAnnihilator : ℤ) * (Fintype.card W : ℤ) = 2048 := by
    exact_mod_cast hprod
  have hle' : (Fintype.card W.dualAnnihilator : ℤ) ≤ 4 := by exact_mod_cast hle
  linarith only [hl, h', hp, hle']

/-- The same cutoff when the quotient image is enumerated through its
surjective linear map. A finite type can carry either enumeration. -/
theorem rank_le_eight_of_enumeration (W : Submodule Bit Q) (a : Fintype ↥W)
    (hmean : 2 * (∑ q ∈ @univ ↥W a, leader q.1) < 7 * (Nat.card W : ℤ)) :
    Module.finrank Bit W ≤ 8 := by
  classical
  have he : a = Subtype.fintype (fun x : Q => x ∈ W) := Subsingleton.elim _ _
  subst a
  apply rank_le_eight W
  simpa only [Nat.card_eq_fintype_card] using hmean

end Levine.Quotient
