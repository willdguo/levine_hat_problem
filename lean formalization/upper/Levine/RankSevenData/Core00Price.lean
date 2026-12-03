import Levine.RankSevenData.Core00Uniform00
import Levine.RankSevenData.Core00Uniform01
import Levine.RankSevenData.Core00Weighted00
import Levine.RankSevenData.Core00Weighted01
import Levine.RankSevenData.Collapsed00
import Levine.RankSevenData.PriceProfile

namespace Levine.RankSeven.Data.Core00

open Anchor CutSpace QuotientBridge SpaceCensus LowSigned CoreProfile

private theorem allPays (g : Fin 2) (t : Fin 8) : Pays 0 (layout g) ArchiveCore00.loc Chart00.p Chart00.r (Chart00.rep t) := by
  fin_cases g <;> fin_cases t
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S000.P00R00_fits S000.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S001.P00R01_fits S001.small
  · exact W0.P00R02_pays
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S002.P00R03_fits S002.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S003.P00R04_fits S003.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S004.P00R05_fits S004.small
  · exact W1.P00R06_pays
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S005.P00R07_fits S005.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S000.P01R00_fits S000.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S001.P01R01_fits S001.small
  · exact W0.P01R02_pays
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S002.P01R03_fits S002.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S003.P01R04_fits S003.small
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S004.P01R05_fits S004.small
  · exact W1.P01R06_pays
  · exact uniform_pays 0 _ ArchiveCore00.loc Chart00.p Chart00.r Chart00.positions _ _ S005.P01R07_fits S005.small

private theorem layouts_cover : ∀ g∈Collapsed00.hard,∃ i : Fin 2,graph i=g := by decide +kernel

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 0)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases Collapsed00.price_or_hard d image with paid|⟨hats,nd,membership⟩
  · exact paid
  obtain ⟨i,eq⟩:=layouts_cover _ membership
  have marked:=reads i
  rw [eq] at marked
  obtain ⟨e,o,placed⟩:=Cores.physical_matches d.first d.second ArchiveCore00.loc hats nd (layout i) marked
  let obs:=word (o ∘ Chart00.r)
  exact allPays i (Chart00.index obs) d image e o placed _ _ (Chart00.orbit obs)

end Levine.RankSeven.Data.Core00
