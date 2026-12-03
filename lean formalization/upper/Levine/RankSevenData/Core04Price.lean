import Levine.RankSevenData.Core04Group0
import Levine.RankSevenData.Core04Group1
import Levine.RankSevenData.Core04Group2
import Levine.RankSevenData.Core04Group3
import Levine.RankSevenData.Core04Group4
import Levine.RankSevenData.Core04Group5
import Levine.RankSevenData.Core04Group6
import Levine.RankSevenData.Core04Group7
import Levine.RankSevenData.Collapsed04

namespace Levine.RankSeven.Data.Core04

open Anchor CutSpace QuotientBridge SpaceCensus SpaceCensus.Packed LowSigned CoreProfile

private theorem allFits (g : Fin 8) (t : Fin 16) : ∃ p : List ℕ, Fits 4 (layout g) Chart04.p Chart04.r (Chart04.rep t) (fun z=>(value p (encoded z):ℤ)) ∧ Small p := by
  fin_cases g <;> fin_cases t
  · exact ⟨_,S007.P00R00_fits,S007.small⟩
  · exact ⟨_,S007.P00R01_fits,S007.small⟩
  · exact ⟨_,S008.P00R02_fits,S008.small⟩
  · exact ⟨_,S003.P00R03_fits,S003.small⟩
  · exact ⟨_,S002.P00R04_fits,S002.small⟩
  · exact ⟨_,S002.P00R05_fits,S002.small⟩
  · exact ⟨_,S002.P00R06_fits,S002.small⟩
  · exact ⟨_,S002.P00R07_fits,S002.small⟩
  · exact ⟨_,S002.P00R08_fits,S002.small⟩
  · exact ⟨_,S002.P00R09_fits,S002.small⟩
  · exact ⟨_,S002.P00R10_fits,S002.small⟩
  · exact ⟨_,S002.P00R11_fits,S002.small⟩
  · exact ⟨_,S006.P00R12_fits,S006.small⟩
  · exact ⟨_,S008.P00R13_fits,S008.small⟩
  · exact ⟨_,S007.P00R14_fits,S007.small⟩
  · exact ⟨_,S003.P00R15_fits,S003.small⟩
  · exact ⟨_,S008.P01R00_fits,S008.small⟩
  · exact ⟨_,S004.P01R01_fits,S004.small⟩
  · exact ⟨_,S005.P01R02_fits,S005.small⟩
  · exact ⟨_,S007.P01R03_fits,S007.small⟩
  · exact ⟨_,S002.P01R04_fits,S002.small⟩
  · exact ⟨_,S002.P01R05_fits,S002.small⟩
  · exact ⟨_,S002.P01R06_fits,S002.small⟩
  · exact ⟨_,S002.P01R07_fits,S002.small⟩
  · exact ⟨_,S002.P01R08_fits,S002.small⟩
  · exact ⟨_,S002.P01R09_fits,S002.small⟩
  · exact ⟨_,S002.P01R10_fits,S002.small⟩
  · exact ⟨_,S002.P01R11_fits,S002.small⟩
  · exact ⟨_,S007.P01R12_fits,S007.small⟩
  · exact ⟨_,S007.P01R13_fits,S007.small⟩
  · exact ⟨_,S000.P01R14_fits,S000.small⟩
  · exact ⟨_,S008.P01R15_fits,S008.small⟩
  · exact ⟨_,S002.P02R00_fits,S002.small⟩
  · exact ⟨_,S002.P02R01_fits,S002.small⟩
  · exact ⟨_,S002.P02R02_fits,S002.small⟩
  · exact ⟨_,S002.P02R03_fits,S002.small⟩
  · exact ⟨_,S007.P02R04_fits,S007.small⟩
  · exact ⟨_,S003.P02R05_fits,S003.small⟩
  · exact ⟨_,S006.P02R06_fits,S006.small⟩
  · exact ⟨_,S008.P02R07_fits,S008.small⟩
  · exact ⟨_,S008.P02R08_fits,S008.small⟩
  · exact ⟨_,S003.P02R09_fits,S003.small⟩
  · exact ⟨_,S007.P02R10_fits,S007.small⟩
  · exact ⟨_,S007.P02R11_fits,S007.small⟩
  · exact ⟨_,S002.P02R12_fits,S002.small⟩
  · exact ⟨_,S002.P02R13_fits,S002.small⟩
  · exact ⟨_,S002.P02R14_fits,S002.small⟩
  · exact ⟨_,S002.P02R15_fits,S002.small⟩
  · exact ⟨_,S002.P03R00_fits,S002.small⟩
  · exact ⟨_,S002.P03R01_fits,S002.small⟩
  · exact ⟨_,S002.P03R02_fits,S002.small⟩
  · exact ⟨_,S002.P03R03_fits,S002.small⟩
  · exact ⟨_,S007.P03R04_fits,S007.small⟩
  · exact ⟨_,S007.P03R05_fits,S007.small⟩
  · exact ⟨_,S008.P03R06_fits,S008.small⟩
  · exact ⟨_,S000.P03R07_fits,S000.small⟩
  · exact ⟨_,S004.P03R08_fits,S004.small⟩
  · exact ⟨_,S008.P03R09_fits,S008.small⟩
  · exact ⟨_,S007.P03R10_fits,S007.small⟩
  · exact ⟨_,S005.P03R11_fits,S005.small⟩
  · exact ⟨_,S002.P03R12_fits,S002.small⟩
  · exact ⟨_,S002.P03R13_fits,S002.small⟩
  · exact ⟨_,S002.P03R14_fits,S002.small⟩
  · exact ⟨_,S002.P03R15_fits,S002.small⟩
  · exact ⟨_,S002.P04R00_fits,S002.small⟩
  · exact ⟨_,S002.P04R01_fits,S002.small⟩
  · exact ⟨_,S002.P04R02_fits,S002.small⟩
  · exact ⟨_,S002.P04R03_fits,S002.small⟩
  · exact ⟨_,S007.P04R04_fits,S007.small⟩
  · exact ⟨_,S007.P04R05_fits,S007.small⟩
  · exact ⟨_,S008.P04R06_fits,S008.small⟩
  · exact ⟨_,S003.P04R07_fits,S003.small⟩
  · exact ⟨_,S001.P04R08_fits,S001.small⟩
  · exact ⟨_,S008.P04R09_fits,S008.small⟩
  · exact ⟨_,S007.P04R10_fits,S007.small⟩
  · exact ⟨_,S003.P04R11_fits,S003.small⟩
  · exact ⟨_,S002.P04R12_fits,S002.small⟩
  · exact ⟨_,S002.P04R13_fits,S002.small⟩
  · exact ⟨_,S002.P04R14_fits,S002.small⟩
  · exact ⟨_,S002.P04R15_fits,S002.small⟩
  · exact ⟨_,S001.P05R00_fits,S001.small⟩
  · exact ⟨_,S008.P05R01_fits,S008.small⟩
  · exact ⟨_,S007.P05R02_fits,S007.small⟩
  · exact ⟨_,S003.P05R03_fits,S003.small⟩
  · exact ⟨_,S002.P05R04_fits,S002.small⟩
  · exact ⟨_,S002.P05R05_fits,S002.small⟩
  · exact ⟨_,S002.P05R06_fits,S002.small⟩
  · exact ⟨_,S002.P05R07_fits,S002.small⟩
  · exact ⟨_,S002.P05R08_fits,S002.small⟩
  · exact ⟨_,S002.P05R09_fits,S002.small⟩
  · exact ⟨_,S002.P05R10_fits,S002.small⟩
  · exact ⟨_,S002.P05R11_fits,S002.small⟩
  · exact ⟨_,S007.P05R12_fits,S007.small⟩
  · exact ⟨_,S007.P05R13_fits,S007.small⟩
  · exact ⟨_,S008.P05R14_fits,S008.small⟩
  · exact ⟨_,S003.P05R15_fits,S003.small⟩
  · exact ⟨_,S002.P06R00_fits,S002.small⟩
  · exact ⟨_,S002.P06R01_fits,S002.small⟩
  · exact ⟨_,S002.P06R02_fits,S002.small⟩
  · exact ⟨_,S002.P06R03_fits,S002.small⟩
  · exact ⟨_,S004.P06R04_fits,S004.small⟩
  · exact ⟨_,S008.P06R05_fits,S008.small⟩
  · exact ⟨_,S007.P06R06_fits,S007.small⟩
  · exact ⟨_,S007.P06R07_fits,S007.small⟩
  · exact ⟨_,S007.P06R08_fits,S007.small⟩
  · exact ⟨_,S007.P06R09_fits,S007.small⟩
  · exact ⟨_,S008.P06R10_fits,S008.small⟩
  · exact ⟨_,S005.P06R11_fits,S005.small⟩
  · exact ⟨_,S002.P06R12_fits,S002.small⟩
  · exact ⟨_,S002.P06R13_fits,S002.small⟩
  · exact ⟨_,S002.P06R14_fits,S002.small⟩
  · exact ⟨_,S002.P06R15_fits,S002.small⟩
  · exact ⟨_,S007.P07R00_fits,S007.small⟩
  · exact ⟨_,S007.P07R01_fits,S007.small⟩
  · exact ⟨_,S008.P07R02_fits,S008.small⟩
  · exact ⟨_,S005.P07R03_fits,S005.small⟩
  · exact ⟨_,S002.P07R04_fits,S002.small⟩
  · exact ⟨_,S002.P07R05_fits,S002.small⟩
  · exact ⟨_,S002.P07R06_fits,S002.small⟩
  · exact ⟨_,S002.P07R07_fits,S002.small⟩
  · exact ⟨_,S002.P07R08_fits,S002.small⟩
  · exact ⟨_,S002.P07R09_fits,S002.small⟩
  · exact ⟨_,S002.P07R10_fits,S002.small⟩
  · exact ⟨_,S002.P07R11_fits,S002.small⟩
  · exact ⟨_,S004.P07R12_fits,S004.small⟩
  · exact ⟨_,S008.P07R13_fits,S008.small⟩
  · exact ⟨_,S007.P07R14_fits,S007.small⟩
  · exact ⟨_,S007.P07R15_fits,S007.small⟩

private theorem layouts_cover : ∀ g∈Collapsed04.hard,∃ i : Fin 8,graph i=g := by decide +kernel

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 4)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  rcases Collapsed04.price_or_hard d image with paid|⟨hats,nd,membership⟩
  · exact paid
  obtain ⟨i,eq⟩:=layouts_cover _ membership
  have marked:=reads i
  rw [eq] at marked
  obtain ⟨e,o,placed⟩:=Cores.physical_matches d.first d.second FourCore.loc hats nd (layout i) marked
  let obs:=word (o ∘ Chart04.r)
  let u:=Chart04.index obs
  obtain ⟨p,fits,mean⟩:=allFits i u
  exact ⟨_,CoreProfile.price d 4 image (layout i) FourCore.loc e o placed Chart04.p Chart04.r Chart04.positions
    _ _ _ (Chart04.orbit obs) _ fits (mean _ (Ambient.covers d.first d.second image (Ambient.seven_rank 4)))⟩

end Levine.RankSeven.Data.Core04
