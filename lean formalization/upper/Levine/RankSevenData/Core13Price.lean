import Levine.RankSevenData.Core13Uniform00
import Levine.RankSevenData.Core13Uniform01
import Levine.RankSevenData.Core13Uniform02
import Levine.RankSevenData.Core13Uniform03
import Levine.RankSevenData.Core13Uniform04
import Levine.RankSevenData.Core13Uniform05
import Levine.RankSevenData.Core13Weighted00
import Levine.RankSevenData.Core13Weighted01
import Levine.RankSevenData.Core13Weighted02
import Levine.RankSevenData.Collapsed13
import Levine.RankSevenData.PriceProfile

namespace Levine.RankSeven.Data.Core13

open Anchor CutSpace QuotientBridge SpaceCensus LowSigned CoreProfile

private theorem allPays (g : Fin 8) (t : Fin 16) : Pays 13 (layout g) ArchiveCore13.loc Chart13.p Chart13.r (Chart13.rep t) := by
  fin_cases g <;> fin_cases t
  · exact W0.P00R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P00R01_fits S000.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P00R02_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S002.P00R03_fits S002.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P00R04_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S004.P00R05_fits S004.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S005.P00R06_fits S005.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P00R07_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P00R08_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S008.P00R09_fits S008.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S009.P00R10_fits S009.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P00R11_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S011.P00R12_fits S011.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P00R13_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P00R14_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S014.P00R15_fits S014.small
  · exact W1.P01R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P01R01_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P01R02_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S015.P01R03_fits S015.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P01R04_fits S000.small
  · exact W2.P01R05_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S016.P01R06_fits S016.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P01R07_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P01R08_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S017.P01R09_fits S017.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S018.P01R10_fits S018.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P01R11_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S019.P01R12_fits S019.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P01R13_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P01R14_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S020.P01R15_fits S020.small
  · exact W1.P02R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P02R01_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P02R02_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S015.P02R03_fits S015.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P02R04_fits S000.small
  · exact W2.P02R05_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S016.P02R06_fits S016.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P02R07_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P02R08_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S017.P02R09_fits S017.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S018.P02R10_fits S018.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P02R11_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S019.P02R12_fits S019.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P02R13_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P02R14_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S020.P02R15_fits S020.small
  · exact W0.P03R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P03R01_fits S000.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P03R02_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S002.P03R03_fits S002.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P03R04_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S004.P03R05_fits S004.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S005.P03R06_fits S005.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P03R07_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P03R08_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S008.P03R09_fits S008.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S009.P03R10_fits S009.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P03R11_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S011.P03R12_fits S011.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P03R13_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P03R14_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S014.P03R15_fits S014.small
  · exact W1.P04R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P04R01_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P04R02_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S015.P04R03_fits S015.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P04R04_fits S000.small
  · exact W2.P04R05_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S016.P04R06_fits S016.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P04R07_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P04R08_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S017.P04R09_fits S017.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S018.P04R10_fits S018.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P04R11_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S019.P04R12_fits S019.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P04R13_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P04R14_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S020.P04R15_fits S020.small
  · exact W0.P05R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P05R01_fits S000.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P05R02_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S002.P05R03_fits S002.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P05R04_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S004.P05R05_fits S004.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S005.P05R06_fits S005.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P05R07_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P05R08_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S008.P05R09_fits S008.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S009.P05R10_fits S009.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P05R11_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S011.P05R12_fits S011.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P05R13_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P05R14_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S014.P05R15_fits S014.small
  · exact W0.P06R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P06R01_fits S000.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P06R02_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S002.P06R03_fits S002.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P06R04_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S004.P06R05_fits S004.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S005.P06R06_fits S005.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P06R07_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P06R08_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S008.P06R09_fits S008.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S009.P06R10_fits S009.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P06R11_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S011.P06R12_fits S011.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P06R13_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P06R14_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S014.P06R15_fits S014.small
  · exact W1.P07R00_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S003.P07R01_fits S003.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S006.P07R02_fits S006.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S015.P07R03_fits S015.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S000.P07R04_fits S000.small
  · exact W2.P07R05_pays
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S016.P07R06_fits S016.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S001.P07R07_fits S001.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S012.P07R08_fits S012.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S017.P07R09_fits S017.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S018.P07R10_fits S018.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S013.P07R11_fits S013.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S019.P07R12_fits S019.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S007.P07R13_fits S007.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S010.P07R14_fits S010.small
  · exact uniform_pays 13 _ ArchiveCore13.loc Chart13.p Chart13.r Chart13.positions _ _ S020.P07R15_fits S020.small

private theorem layouts_cover : ∀ g∈Collapsed13.hard,∃ i : Fin 8,graph i=g := by decide +kernel

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 13)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases Collapsed13.price_or_hard d image with paid|⟨hats,nd,membership⟩
  · exact paid
  obtain ⟨i,eq⟩:=layouts_cover _ membership
  have marked:=reads i
  rw [eq] at marked
  obtain ⟨e,o,placed⟩:=Cores.physical_matches d.first d.second ArchiveCore13.loc hats nd (layout i) marked
  let obs:=word (o ∘ Chart13.r)
  exact allPays i (Chart13.index obs) d image e o placed _ _ (Chart13.orbit obs)

end Levine.RankSeven.Data.Core13
