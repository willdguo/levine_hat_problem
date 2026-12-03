import Levine.RankSevenData.Core15Uniform00
import Levine.RankSevenData.Core15Uniform01
import Levine.RankSevenData.Core15Uniform02
import Levine.RankSevenData.Core15Uniform03
import Levine.RankSevenData.Core15Uniform04
import Levine.RankSevenData.Core15Uniform05
import Levine.RankSevenData.PriceProfile
namespace Levine.RankSeven.Data.Core15

open CutSpace LowSigned CoreProfile

def exceptional : List (Fin 8 × Fin 16) := [(2, 15), (3, 0), (4, 15), (5, 0)]
theorem easy (g : Fin 8) (i : Fin 16) (ok : (g,i)∉exceptional) :
    Pays 15 (layout g) ArchiveCore15.loc Chart15.p Chart15.r (Chart15.rep i) := by
  fin_cases g <;> fin_cases i
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S000.P00R00_fits S000.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S001.P00R01_fits S001.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S002.P00R02_fits S002.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S003.P00R03_fits S003.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S004.P00R04_fits S004.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S005.P00R05_fits S005.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S006.P00R06_fits S006.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S007.P00R07_fits S007.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S008.P00R08_fits S008.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S009.P00R09_fits S009.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S010.P00R10_fits S010.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S011.P00R11_fits S011.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S012.P00R12_fits S012.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S013.P00R13_fits S013.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S014.P00R14_fits S014.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S015.P00R15_fits S015.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S015.P01R00_fits S015.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S014.P01R01_fits S014.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S013.P01R02_fits S013.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S012.P01R03_fits S012.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S011.P01R04_fits S011.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S010.P01R05_fits S010.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S009.P01R06_fits S009.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S008.P01R07_fits S008.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S007.P01R08_fits S007.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S006.P01R09_fits S006.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S005.P01R10_fits S005.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S004.P01R11_fits S004.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S003.P01R12_fits S003.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S002.P01R13_fits S002.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S001.P01R14_fits S001.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S000.P01R15_fits S000.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S016.P02R00_fits S016.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S017.P02R01_fits S017.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S018.P02R02_fits S018.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S019.P02R03_fits S019.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S020.P02R04_fits S020.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S021.P02R05_fits S021.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S022.P02R06_fits S022.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S023.P02R07_fits S023.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S024.P02R08_fits S024.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S025.P02R09_fits S025.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S026.P02R10_fits S026.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S027.P02R11_fits S027.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S028.P02R12_fits S028.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S029.P02R13_fits S029.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S030.P02R14_fits S030.small
  · exact (ok (by decide)).elim
  · exact (ok (by decide)).elim
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S030.P03R01_fits S030.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S029.P03R02_fits S029.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S028.P03R03_fits S028.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S027.P03R04_fits S027.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S026.P03R05_fits S026.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S025.P03R06_fits S025.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S024.P03R07_fits S024.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S023.P03R08_fits S023.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S022.P03R09_fits S022.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S021.P03R10_fits S021.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S020.P03R11_fits S020.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S019.P03R12_fits S019.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S018.P03R13_fits S018.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S017.P03R14_fits S017.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S016.P03R15_fits S016.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S016.P04R00_fits S016.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S017.P04R01_fits S017.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S018.P04R02_fits S018.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S019.P04R03_fits S019.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S020.P04R04_fits S020.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S021.P04R05_fits S021.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S022.P04R06_fits S022.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S023.P04R07_fits S023.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S024.P04R08_fits S024.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S025.P04R09_fits S025.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S026.P04R10_fits S026.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S027.P04R11_fits S027.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S028.P04R12_fits S028.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S029.P04R13_fits S029.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S030.P04R14_fits S030.small
  · exact (ok (by decide)).elim
  · exact (ok (by decide)).elim
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S030.P05R01_fits S030.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S029.P05R02_fits S029.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S028.P05R03_fits S028.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S027.P05R04_fits S027.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S026.P05R05_fits S026.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S025.P05R06_fits S025.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S024.P05R07_fits S024.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S023.P05R08_fits S023.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S022.P05R09_fits S022.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S021.P05R10_fits S021.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S020.P05R11_fits S020.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S019.P05R12_fits S019.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S018.P05R13_fits S018.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S017.P05R14_fits S017.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S016.P05R15_fits S016.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S000.P06R00_fits S000.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S001.P06R01_fits S001.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S002.P06R02_fits S002.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S003.P06R03_fits S003.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S004.P06R04_fits S004.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S005.P06R05_fits S005.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S006.P06R06_fits S006.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S007.P06R07_fits S007.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S008.P06R08_fits S008.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S009.P06R09_fits S009.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S010.P06R10_fits S010.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S011.P06R11_fits S011.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S012.P06R12_fits S012.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S013.P06R13_fits S013.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S014.P06R14_fits S014.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S015.P06R15_fits S015.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S015.P07R00_fits S015.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S014.P07R01_fits S014.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S013.P07R02_fits S013.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S012.P07R03_fits S012.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S011.P07R04_fits S011.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S010.P07R05_fits S010.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S009.P07R06_fits S009.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S008.P07R07_fits S008.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S007.P07R08_fits S007.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S006.P07R09_fits S006.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S005.P07R10_fits S005.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S004.P07R11_fits S004.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S003.P07R12_fits S003.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S002.P07R13_fits S002.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S001.P07R14_fits S001.small
  · exact uniform_pays 15 _ ArchiveCore15.loc Chart15.p Chart15.r Chart15.positions _ _ S000.P07R15_fits S000.small

end Levine.RankSeven.Data.Core15
