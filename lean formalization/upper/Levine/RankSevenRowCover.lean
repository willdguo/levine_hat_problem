import Levine.RankSevenChartPrice

/-! Applying syndrome-fiber prices after the physical distance and
cardinality tests. An optimizing observation rule with large total
obeys both tests, in the same coordinates used by the Fourier sum. -/

namespace Levine.RankSeven

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus Finset
open BitScores
open scoped Classical BigOperators
set_option maxHeartbeats 4800000
set_option diagnostics true
attribute [local irreducible] BitScores.planes

def RowCover (k : Fin 37) : Prop :=
  ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 →
    2*(((2^(a.val-7):ℕ):ℤ)*(rowMass k:ℤ)+8+max 0 (8*((a.val:ℤ)+1)-60))<7*((2^a.val:ℕ):ℤ) →
    ∃ (m : Fin 16) (ceil : Fin 16→ℤ),
      Spectrum.capVerified (fun x=>(Packed.value (planes k.val m) (encoded x):ℤ)) ceil ∧
      5*(∑ w∈Spectrum.syndromes p,ceil w)≤threshold m*2048

theorem price_of_row {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (covered : RowCover k) : ∃ w,VisibleCensus.priceCheck d w := by
  let S := LinearMap.range (cutMap d.first d.second)
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) S
  let p := Module.finrank Bit S
  let e := Spectrum.charts d.first d.second image (Ambient.seven_rank k)
  have ranks := physical_rank d.first d.second k image
  change 7≤p ∧ p≤11 at ranks
  let ftotal := fun f : Word n→Four→ₗ[Bit] Bit=>∑ x,∑ v,value d.first d.second f x v
  by_cases all : ∀f,ftotal f≤6*(wordCount n:ℤ)
  · exact ⟨_,price_of_total d all⟩
  push_neg at all
  obtain ⟨f,high⟩ := all
  have odd : ¬∃ side : Fin n→Bool,∀ v,side (d.first v)≠side (d.second v) := by
    rintro ⟨s,hs⟩
    exact (not_lt_of_ge ((total_le_hits _ _ f).trans (bipartite_sum _ _ s hs))) high
  have dist := strict_distance d.first d.second f d.distinct odd high
  dsimp only at dist
  rw [image,Ambient.seven_rank k,mass_table] at dist
  have cover := Ambient.covers d.first d.second image (Ambient.seven_rank k)
  obtain ⟨q,row⟩ := Spectrum.choose_row T
  have card := Spectrum.row_card T cover q row
  have eq : Fintype.card T=2^p := by
    rw [Fintype.card_congr e.toEquiv,Module.card_eq_pow_finrank (K:=Bit) (V:=S)]
    rfl
  rw [eq] at card
  obtain ⟨m,ceil,ok,cap⟩ := covered q ⟨p,by omega⟩ ranks.1 card dist
  exact ⟨_,price_packed d k m image (Spectrum.price_mean T cover q row _ ceil _ ok cap)⟩

end Levine.RankSeven
