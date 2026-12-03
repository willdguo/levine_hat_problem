import Levine.RankSevenData.Core16Uniform00
import Levine.RankSevenData.Core16Uniform01
import Levine.RankSevenData.Core16Uniform02
import Levine.RankSevenData.PriceProfile
namespace Levine.RankSeven.Data.Core16

open CutSpace LowSigned CoreProfile

def exceptional : List (Fin 8 × Fin 16) := [(0, 3), (0, 15), (1, 3), (1, 15), (2, 3), (2, 15), (3, 3), (3, 15), (4, 0), (4, 12), (5, 0), (5, 12), (6, 0), (6, 12), (7, 0), (7, 12)]
theorem easy (g : Fin 8) (i : Fin 16) (ok : (g,i)∉exceptional) :
    Pays 16 (layout g) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep i) := by
  fin_cases g <;> fin_cases i
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P00R00_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P00R01_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P00R02_fits S002.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P00R04_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P00R05_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P00R06_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P00R07_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P00R08_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P00R09_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P00R10_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P00R11_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P00R12_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P00R13_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P00R14_fits S013.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P01R00_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P01R01_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P01R02_fits S013.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P01R04_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P01R05_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P01R06_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P01R07_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P01R08_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P01R09_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P01R10_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P01R11_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P01R12_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P01R13_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P01R14_fits S002.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P02R00_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P02R01_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P02R02_fits S013.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P02R04_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P02R05_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P02R06_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P02R07_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P02R08_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P02R09_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P02R10_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P02R11_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P02R12_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P02R13_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P02R14_fits S002.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P03R00_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P03R01_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P03R02_fits S002.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P03R04_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P03R05_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P03R06_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P03R07_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P03R08_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P03R09_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P03R10_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P03R11_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P03R12_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P03R13_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P03R14_fits S013.small
  · exact (ok (by decide)).elim
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P04R01_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P04R02_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P04R03_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P04R04_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P04R05_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P04R06_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P04R07_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P04R08_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P04R09_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P04R10_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P04R11_fits S003.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P04R13_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P04R14_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P04R15_fits S000.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P05R01_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P05R02_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P05R03_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P05R04_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P05R05_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P05R06_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P05R07_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P05R08_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P05R09_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P05R10_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P05R11_fits S007.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P05R13_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P05R14_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P05R15_fits S011.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P06R01_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P06R02_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P06R03_fits S000.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P06R04_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P06R05_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P06R06_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P06R07_fits S003.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P06R08_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P06R09_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P06R10_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P06R11_fits S007.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P06R13_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P06R14_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P06R15_fits S011.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S013.P07R01_fits S013.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S012.P07R02_fits S012.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S011.P07R03_fits S011.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S010.P07R04_fits S010.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S009.P07R05_fits S009.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S008.P07R06_fits S008.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S007.P07R07_fits S007.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S006.P07R08_fits S006.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S005.P07R09_fits S005.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S004.P07R10_fits S004.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S003.P07R11_fits S003.small
  · exact (ok (by decide)).elim
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S002.P07R13_fits S002.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S001.P07R14_fits S001.small
  · exact uniform_pays 16 _ ArchiveCore16.loc Chart16.p Chart16.r Chart16.positions _ _ S000.P07R15_fits S000.small

end Levine.RankSeven.Data.Core16
