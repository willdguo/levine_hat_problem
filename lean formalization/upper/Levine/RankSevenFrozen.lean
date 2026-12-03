import Levine.RankSevenChartPrice

/-! A frequency known to lie in the physical annihilator is the only
frequency of its syndrome there. This lets its actual coefficient
replace the maximum over the entire syndrome fiber. -/

namespace Levine.RankSeven.Frozen

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier
open scoped BigOperators Classical
set_option maxHeartbeats 4800000
attribute [local irreducible] BitScores.planes

def code (s : Fin 16) : Code := ⟨s.val,by omega⟩
def axis (s : Fin 16) : Q := vector (code s)

theorem syndrome_axis : ∀ s : Fin 16,Ambient.syndrome (r:=7) (axis s)=s := by decide

def cap (s : Fin 16) (c : ℤ) (bound : Fin 16→ℤ) (b : Fin 16) := if b=s then c else bound b

theorem sum_cap (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (p : FourSubspaces.Index) (row : Spectrum.imageEq T p) (s : Fin 16) (v : Q)
    (tagged : Ambient.syndrome (r:=7) v=s) (present : v∈orthogonal T)
    (g : Q→ℤ) (bound : Fin 16→ℤ) (c : ℤ) (verified : Spectrum.capVerified g bound)
    (fixed : coefficient g v≤c) :
    (∑ z : orthogonal T,coefficient g z.val)≤∑ b∈Spectrum.syndromes p,cap s c bound b := by
  have inj := Ambient.syndrome_injective T cover
  change (univ.image (fun z:orthogonal T=>Ambient.syndrome (r:=7) z.val))=Spectrum.syndromes p at row
  rw [←row,sum_image (fun _ _ _ _ eq=>inj eq)]
  apply sum_le_sum
  intro z _
  by_cases same : Ambient.syndrome (r:=7) z.val=s
  · have exactFrequency : z=⟨v,present⟩ := inj (same.trans tagged.symm)
    rw [cap,if_pos same,exactFrequency]
    exact fixed
  · rw [cap,if_neg same]
    by_cases zero : Ambient.syndrome (r:=7) z.val=0
    · have exactZero : z=0 := inj (zero.trans (show Ambient.syndrome (r:=7) (0:Q)=0 from rfl).symm)
      subst z;exact verified.1
    · exact verified.2 _ zero

private theorem transfer (T : Submodule Bit Q) (g : Q→ℤ) (a : ℤ)
    (small : 5*(∑ z : orthogonal T,coefficient g z.val)≤a*2048) :
    5*(∑ x : T,g x.val)≤a*Fintype.card T := by
  letI := CutSpectrum.dualFintype (V:=Q)
  let e : orthogonal T ≃ T.dualAnnihilator := dual.toEquiv.subtypeEquiv (fun _=>Iff.rfl)
  have eq := Equiv.sum_comp e (fun z : T.dualAnnihilator=>CutSpectrum.coefficient g z.val)
  have terms (z:orthogonal T) : CutSpectrum.coefficient g (e z).val=coefficient g z.val := rfl
  simp only [terms] at eq
  by_contra! high
  have lb := (CutSpectrum.mean_test T g a 5).mp high
  rw [←eq,show Fintype.card Q=2048 by simp [Q,Cube,show Fintype.card Bit=2 by decide]] at lb
  have incompatible (b c : Fintype (orthogonal T))
      (lo : a*2048<5*∑ z∈@univ (orthogonal T) b,coefficient g z.val)
      (hi : 5*(∑ z∈@univ (orthogonal T) c,coefficient g z.val)≤a*2048) : False := by
    cases Subsingleton.elim b c;exact (not_lt_of_ge hi) lo
  exact incompatible _ _ lb small

abbrev physical {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) :=
  Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap d.first d.second))

abbrev price (k : Fin 37) (m : Fin 16) (x : Q) : ℤ := Packed.value (BitScores.planes k.val m) (encoded x)

theorem pay_point {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (s m : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (v : Q) (tagged : Ambient.syndrome (r:=7) v=s)
    (p : FourSubspaces.Index) (bound : Fin 16→ℤ) (c : ℤ)
    (row : Spectrum.imageEq (physical d k) p) (present : v∈orthogonal (physical d k))
    (verified : Spectrum.capVerified (price k m) bound) (fixed : coefficient (price k m) v≤c)
    (budget : 5*(∑ w∈Spectrum.syndromes p,cap s c bound w)≤BitScores.threshold m*2048) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  apply price_packed d k m image
  apply transfer (physical d k) (price k m) (BitScores.threshold m)
  exact (mul_le_mul_of_nonneg_left (sum_cap _ (Ambient.covers d.first d.second image (Ambient.seven_rank k))
    p row s v tagged present _ bound c verified fixed) (by decide : (0:ℤ)≤5)).trans budget

theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (s m : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (p : FourSubspaces.Index) (bound : Fin 16→ℤ) (c : ℤ)
    (row : Spectrum.imageEq (physical d k) p) (present : axis s∈orthogonal (physical d k))
    (verified : Spectrum.capVerified (price k m) bound) (fixed : coefficient (price k m) (axis s)≤c)
    (budget : 5*(∑ w∈Spectrum.syndromes p,cap s c bound w)≤BitScores.threshold m*2048) :
    VisibleCensus.priceCheck d (BitScores.normals m) :=
  pay_point d k s m image (axis s) (syndrome_axis s) p bound c row present verified fixed budget

end Levine.RankSeven.Frozen
