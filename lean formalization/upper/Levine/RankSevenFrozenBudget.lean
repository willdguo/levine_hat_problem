import Levine.RankSevenFrozen

/-! With a nonzero frequency fixed in the annihilator, both its
syndrome and zero occur. Every other syndrome can be charged its
positive part, regardless of which four-bit image occurs. -/

namespace Levine.RankSeven.Frozen

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier
open scoped BigOperators Classical

def total (s : Fin 16) (c : ℤ) (bounds : Fin 16→ℤ) (w : Fin 16) :=
  if w=s then c else if w=0 then bounds 0 else max 0 (bounds w)

theorem pay_all {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (s m : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (v : Q) (syn : Ambient.syndrome (r:=7) v=s) (present : v∈orthogonal (physical d k))
    (bounds : Fin 16→ℤ) (c : ℤ) (verified : Spectrum.capVerified (price k m) bounds)
    (fixed : coefficient (price k m) v≤c)
    (cost : 5*(∑ w : Fin 16,total s c bounds w)≤BitScores.threshold m*2048) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  obtain ⟨p,row⟩ := Spectrum.choose_row (physical d k)
  apply pay_point d k s m image v syn p bounds c row present verified fixed
  apply le_trans _ cost
  apply mul_le_mul_of_nonneg_left _ (by decide)
  let U := Spectrum.syndromes p
  have occur (z : orthogonal (physical d k)) : Ambient.syndrome (r:=7) z.val∈U := by
    change univ.image (fun z:orthogonal (physical d k)=>Ambient.syndrome (r:=7) z.val)=U at row
    rw [←row];exact mem_image.mpr ⟨z,mem_univ _,rfl⟩
  have origin : (0:Fin 16)∈U := occur 0
  have marked : s∈U := syn ▸ occur ⟨v,present⟩
  calc (∑ w∈U,cap s c bounds w) ≤ ∑ w∈U,total s c bounds w := by
         apply sum_le_sum
         intro w _
         by_cases z:w=0 <;> by_cases t:w=s <;> simp [cap,total,z,t]
       _ ≤ ∑ w : Fin 16,total s c bounds w := by
         apply sum_le_sum_of_subset_of_nonneg (subset_univ _)
         intro w _ outside
         have nz : w≠0 := fun he=>outside (he ▸ origin)
         have nt : w≠s := fun he=>outside (he ▸ marked)
         simp [total,nz,nt]

end Levine.RankSeven.Frozen
