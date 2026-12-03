import Levine.RankSevenChartPrice
import Levine.RankSevenData.R18M00

/-! The exceptional spectrum of row eighteen is sum-free. The ordinary
leader-mass test forces a physical annihilator of order at most four.
The uniform exterior price therefore covers this entire quotient row. -/

namespace Levine.RankSeven

open Anchor Quotient CutSpace FiniteGame QuotientBridge SpaceCensus Finset
open RankEight.Fourier BitScores
open scoped BigOperators Classical

theorem row_eighteen {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 18)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  let k : Fin 37 := 18
  let S := LinearMap.range (cutMap d.first d.second)
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) S
  let p := Module.finrank Bit S
  let g (x : Q) : ℤ := Packed.value (planes 18 0) (encoded x)
  let e := Spectrum.charts d.first d.second (k:=18) image (Ambient.seven_rank k)
  have ranks := physical_rank d.first d.second k image
  change 7≤p ∧ p≤11 at ranks
  by_cases all : ∀ f : Word n→Four→ₗ[Bit] Bit,(∑ x,∑ v,value d.first d.second f x v)≤6*(wordCount n:ℤ)
  · exact price_of_total d all
  push_neg at all
  obtain ⟨f,high⟩ := all
  have odd : ¬∃ side : Fin n→Bool,∀ v,side (d.first v)≠side (d.second v) := by
    rintro ⟨side,hs⟩
    exact (not_lt_of_ge ((total_le_hits _ _ f).trans (bipartite_sum _ _ side hs))) high
  have dist := strict_distance d.first d.second f d.distinct odd high
  dsimp only at dist
  rw [image,show Module.finrank Bit (decode (Archive.basis 7 18))=7 from Ambient.seven_rank k,
    show mass (decode (Archive.basis 7 18))=rowMass 18 from mass_table k] at dist
  have rankTest : ∀ a : Fin 12,7≤a.val →
      2*(((2^(a.val-7):ℕ):ℤ)*(rowMass 18:ℤ)+8+max 0 (8*((a.val:ℤ)+1)-60))<7*((2^a.val:ℕ):ℤ) →
      512≤2^a.val := by decide
  have pbig := rankTest ⟨p,by omega⟩ ranks.1 dist
  have cover := Ambient.covers d.first d.second image (Ambient.seven_rank k)
  obtain ⟨q,row⟩ := Spectrum.choose_row T
  have count := Spectrum.row_card T cover q row
  have hsize : Fintype.card (orthogonal T)=(Spectrum.syndromes q).card := by
    change univ.image (fun z:orthogonal T=>Ambient.syndrome (r:=7) z.val)=_ at row
    rw [←row,card_image_of_injective _ (Ambient.syndrome_injective T cover),card_univ]
  have eq : Fintype.card T=2^p := by
    rw [Fintype.card_congr e.toEquiv,Module.card_eq_pow_finrank (K:=Bit) (V:=S)]
    rfl
  rw [←hsize,eq] at count
  have size : Fintype.card (orthogonal T)≤4 := by nlinarith
  have sum := SumFree.subgroup_bound T cover size (coefficient g) _ Data.R18M00.spikes
  have upper : (∑ x:T,g x.val)≤6*(Fintype.card T:ℤ) := by
    by_contra! tooLarge
    have impossible := required T g tooLarge
    norm_num at impossible
    exact (not_lt_of_ge sum) impossible
  apply (show normals 0=(fun _ : Point=>1) from funext (by intro v;rfl)) ▸ price_packed d k 0 image
  change 5*(∑ x:T,g x.val)≤30*(Fintype.card T:ℤ)
  linarith only [upper]

end Levine.RankSeven
