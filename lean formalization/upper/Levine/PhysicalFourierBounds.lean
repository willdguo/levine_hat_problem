import Levine.RankSevenSpectrum

/-! Fourier coefficients with the same first four bits may be bounded
together. The annihilator of a physical cut space meets each such class
at most once. This gives a uniform bound over every possible extension
of a simplex normal to the remaining coordinates. -/
namespace Levine.PhysicalFourierBounds

open Anchor CutSpace Quotient QuotientBridge SpaceCensus RankSeven Finset
open RankEight.Fourier
open scoped BigOperators Classical

def Image {r : ℕ} (T : Submodule Bit (Cube (r+4))) (p : FourSubspaces.Index) : Prop :=
  (univ : Finset (orthogonal T)).image (fun z => Ambient.syndrome (r:=r) z.val) =
    Spectrum.syndromes p

private theorem image_exists {r : ℕ} (T : Submodule Bit (Cube (r+4))) : ∃ p, Image T p := by
  obtain ⟨p, hp⟩ := Ambient.syndrome_image (r:=r) T
  refine ⟨p, ?_⟩
  ext w
  simp only [Spectrum.syndromes, mem_filter, mem_univ, true_and, mem_image]
  exact (hp w).symm

private noncomputable def dualEquiv {r : ℕ} (T : Submodule Bit (Cube (r+4))) :
    orthogonal T ≃ T.dualAnnihilator := dual.toEquiv.subtypeEquiv (fun _ => Iff.rfl)

theorem card {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : Image T p) :
    (Spectrum.syndromes p).card * Fintype.card T = 2^(r+4) := by
  letI := CutSpectrum.dualFintype (V:=Cube (r+4))
  have prod : Fintype.card T.dualAnnihilator * Fintype.card T = Fintype.card (Cube (r+4)) := by
    rw [Module.card_eq_pow_finrank (K:=Bit) (V:=T.dualAnnihilator),
      Module.card_eq_pow_finrank (K:=Bit) (V:=T), ←pow_add, add_comm,
      Subspace.finrank_add_finrank_dualAnnihilator_eq, Module.card_eq_pow_finrank (K:=Bit) (V:=Cube (r+4))]
  rw [←Fintype.card_congr (dualEquiv T)] at prod
  rw [←image, card_image_of_injective _ (Ambient.syndrome_injective T cover), card_univ]
  exact prod.trans (by simp [Cube, show Fintype.card Bit=2 by decide])

def Lower {r : ℕ} (g : Cube (r+4) → ℤ) (floor : Fin 16 → ℤ) : Prop :=
  floor 0 ≤ coefficient g 0 ∧ ∀ z : Cube (r+4), Ambient.syndrome (r:=r) z ≠ 0 →
    floor (Ambient.syndrome (r:=r) z) ≤ coefficient g z

/-- Every annihilating character contributes at least the bound attached
to its restriction. Character orthogonality then gives the sign of the
total over the actual cut space. -/
theorem nonnegative_on {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : Image T p) (g : Cube (r+4) → ℤ)
    (floor : Fin 16 → ℤ)
    (each : ∀ z : orthogonal T, floor (Ambient.syndrome (r:=r) z.val) ≤ coefficient g z.val)
    (paid : 0 ≤ ∑ a ∈ Spectrum.syndromes p, floor a) : 0 ≤ ∑ x : T, g x.val := by
  letI := CutSpectrum.dualFintype (V:=Cube (r+4))
  have inj := Ambient.syndrome_injective T cover
  have total : 0 ≤ ∑ z : orthogonal T, coefficient g z.val := by
    rw [←image, sum_image (fun _ _ _ _ e => inj e)] at paid
    exact paid.trans (sum_le_sum (fun z _ => each z))
  let e := dualEquiv T
  have transfer := Equiv.sum_comp e (fun φ : T.dualAnnihilator => CutSpectrum.coefficient g φ.val)
  have terms (z : orthogonal T) : CutSpectrum.coefficient g (e z).val = coefficient g z.val := rfl
  simp only [terms] at transfer
  rw [transfer, CutSpectrum.sum_annihilator] at total
  by_contra! negative
  have pos : (0 : ℤ) < Fintype.card T.dualAnnihilator := by exact_mod_cast Fintype.card_pos
  exact (not_lt_of_ge total) (mul_neg_of_pos_of_neg pos negative)

theorem nonnegative {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : Image T p) (g : Cube (r+4) → ℤ)
    (floor : Fin 16 → ℤ) (lo : Lower g floor)
    (paid : 0 ≤ ∑ a ∈ Spectrum.syndromes p, floor a) : 0 ≤ ∑ x : T, g x.val := by
  refine nonnegative_on T cover p image g floor (fun z => ?_) paid
  by_cases hz : Ambient.syndrome (r:=r) z.val = 0
  · have zero : Ambient.syndrome (r:=r) (0 : Cube (r+4)) = 0 := rfl
    have trivial : z = 0 := Ambient.syndrome_injective T cover (hz.trans zero.symm)
    subst z
    exact lo.1
  · exact lo.2 _ hz

end Levine.PhysicalFourierBounds
