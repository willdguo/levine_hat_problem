import Levine.RankSevenData.Collapsed15
import Levine.RankSevenData.Core15Easy
import Levine.RankSevenData.Core15HardPrice
import Levine.RankSevenData.Core15MoveL03R00
import Levine.RankSevenData.Core15MoveL04R15
import Levine.RankSevenData.Core15MoveL05R00

namespace Levine.RankSeven.Data.Core15

open Anchor CutSpace QuotientBridge SpaceCensus LowSigned CoreProfile

private theorem price_at {n : ℕ} (g : Fin 8) (i : Fin 16) (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 15))
    (e : Fin (layout g).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout g) ArchiveCore15.loc d.first d.second e o)
    (idx : Chart15.index (word (o ∘ Chart15.r)) = i) : ∃ w,VisibleCensus.priceCheck d w := by
  have observed := Chart15.orbit (word (o ∘ Chart15.r))
  rw [idx] at observed
  by_cases h : (g,i) ∈ exceptional
  · simp only [exceptional,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at h
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact HardPrice.pays d image e o placed _ _ observed
    · exact Core15MoveL03R00.apply_price d image e o placed idx HardPrice.pays
    · exact Core15MoveL04R15.apply_price d image e o placed idx HardPrice.pays
    · exact Core15MoveL05R00.apply_price d image e o placed idx HardPrice.pays
  · exact easy g i h d image e o placed _ _ observed

private theorem coverage : ∀ g ∈ Collapsed15.hard,∃ i : Fin 8,graph i=g := by decide +kernel

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases Collapsed15.price_or_hard d image with paid|⟨hats,nd,member⟩
  · exact paid
  obtain ⟨i,eq⟩ := coverage _ member
  have marked := reads i
  rw [eq] at marked
  obtain ⟨e,o,placed⟩ := Cores.physical_matches d.first d.second ArchiveCore15.loc hats nd (layout i) marked
  exact price_at i _ d image e o placed rfl

end Levine.RankSeven.Data.Core15
