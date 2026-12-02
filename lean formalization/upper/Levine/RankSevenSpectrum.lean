import Levine.RankSevenPacked
import Levine.CutSpectrum

/-! Every physical cut space has one of the 67 complete syndrome images.
The exact cardinality and the Fourier upper bound use the same image,
which permits the incidence-rank test and the per-syndrome bounds to
be checked together. -/

namespace Levine.RankSeven.Spectrum

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier
open scoped Classical BigOperators

def syndromes (p : FourSubspaces.Index) : Finset FourSubspaces.Code :=
  univ.filter (fun w=>FourSubspaces.has p w=true)

def imageEq (T : Submodule Bit Q) (p : FourSubspaces.Index) : Prop :=
  (univ : Finset (orthogonal T)).image (fun z=>Ambient.syndrome (r:=7) z.val)=syndromes p

theorem choose_row (T : Submodule Bit Q) : ∃ p,imageEq T p := by
  obtain ⟨p,hp⟩ := Ambient.syndrome_image (r:=7) T
  refine ⟨p,?_⟩
  ext w
  simp only [syndromes,mem_filter,mem_univ,true_and,mem_image]
  exact (hp w).symm

private noncomputable def dualEquiv (T : Submodule Bit Q) : orthogonal T ≃ T.dualAnnihilator :=
  dual.toEquiv.subtypeEquiv (fun _=>Iff.rfl)

theorem row_card (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (p : FourSubspaces.Index) (row : imageEq T p) :
    (syndromes p).card*Fintype.card T=2048 := by
  letI := CutSpectrum.dualFintype (V:=Q)
  have cardProd : Fintype.card T.dualAnnihilator*Fintype.card T=Fintype.card Q := by
    rw [Module.card_eq_pow_finrank (K:=Bit) (V:=T.dualAnnihilator),
      Module.card_eq_pow_finrank (K:=Bit) (V:=T),←pow_add,add_comm,
      Subspace.finrank_add_finrank_dualAnnihilator_eq,Module.card_eq_pow_finrank (K:=Bit) (V:=Q)]
  have sizeT := Fintype.card_congr (dualEquiv T)
  rw [←sizeT] at cardProd
  change (univ.image (fun z:orthogonal T=>Ambient.syndrome (r:=7) z.val))=syndromes p at row
  rw [←row,card_image_of_injective _ (Ambient.syndrome_injective T cover),card_univ]
  exact cardProd.trans (by simp [Q,Cube,show Fintype.card Bit=2 by decide])

def capVerified (g : Q→ℤ) (ceil : FourSubspaces.Code→ℤ) : Prop :=
  coefficient g 0≤ceil 0 ∧ ∀ z : Q,Ambient.syndrome (r:=7) z≠0 →
    coefficient g z≤ceil (Ambient.syndrome (r:=7) z)

theorem sum_cap (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (p : FourSubspaces.Index) (row : imageEq T p) (g : Q→ℤ) (ceil : FourSubspaces.Code→ℤ)
    (ok : capVerified g ceil) :
    (∑ z:orthogonal T,coefficient g z.val)≤∑ w∈syndromes p,ceil w := by
  have inj := Ambient.syndrome_injective T cover
  have zero : Ambient.syndrome (r:=7) (0:Q)=0 := rfl
  have each (z : orthogonal T) : coefficient g z.val≤ceil (Ambient.syndrome (r:=7) z.val) := by
    by_cases hz : Ambient.syndrome (r:=7) z.val=0
    · have z0 : z=0 := inj (hz.trans zero.symm)
      subst z; exact ok.1
    · exact ok.2 _ hz
  unfold imageEq at row
  rw [←row,sum_image (fun _ _ _ _ e=>inj e)]
  exact sum_le_sum fun z _=>each z

theorem price_mean (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (p : FourSubspaces.Index) (row : imageEq T p) (g : Q→ℤ) (ceil : FourSubspaces.Code→ℤ)
    (a : ℤ) (ok : capVerified g ceil) (small : 5*(∑ w∈syndromes p,ceil w)≤a*2048) :
    5*(∑ x:T,g x.val)≤a*Fintype.card T := by
  letI := CutSpectrum.dualFintype (V:=Q)
  have cap := sum_cap T cover p row g ceil ok
  let e := dualEquiv T
  have transferred := Equiv.sum_comp e (fun φ : T.dualAnnihilator=>CutSpectrum.coefficient g φ.val)
  have terms (z:orthogonal T) : CutSpectrum.coefficient g (e z).val=coefficient g z.val := rfl
  simp only [terms] at transferred
  by_contra! high
  have spectral := (CutSpectrum.mean_test T g a 5).mp high
  rw [←transferred] at spectral
  rw [show Fintype.card Q=2048 by simp [Q,Cube,show Fintype.card Bit=2 by decide]] at spectral
  have bound := (mul_le_mul_of_nonneg_left cap (by decide : (0:ℤ)≤5)).trans small
  have incompatible (b c : Fintype (orthogonal T))
      (lo : a*2048<5*∑ z∈@univ (orthogonal T) b,coefficient g z.val)
      (hi : 5*(∑ z∈@univ (orthogonal T) c,coefficient g z.val)≤a*2048) : False := by
    cases Subsingleton.elim b c; exact (not_lt_of_ge hi) lo
  exact incompatible _ _ spectral bound

noncomputable def charts {r k n : ℕ} (i j : Point→Fin n)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    (Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ≃ₗ[Bit] LinearMap.range (cutMap i j) :=
  let S := LinearMap.range (cutMap i j)
  let T := Ambient.physicalSpace (r:=r) (k:=k) S
  let f := ((Ambient.packed r k).comp T.subtype).codRestrict S (fun x=>x.property)
  LinearEquiv.ofBijective f ⟨fun _ _ e=>Subtype.ext (Ambient.packed_injective rank (congrArg Subtype.val e)),by
    rintro ⟨c,x,hx⟩
    have valid : coordinates c∈decode (Archive.basis r k) := by
      rw [←hx];exact image ▸ LinearMap.mem_range_self _ x
    obtain ⟨z,hz⟩ := (Ambient.packed_range c).mpr valid
    exact ⟨⟨z,⟨x,hx.trans hz.symm⟩⟩,Subtype.ext hz⟩⟩

theorem charts_apply {r k n : ℕ} (i j : Point→Fin n)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (c : Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) :
    (charts i j image rank c).val=Ambient.packed r k c.val := rfl

end Levine.RankSeven.Spectrum
