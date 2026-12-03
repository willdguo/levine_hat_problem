import Levine.RankSevenData.Core02Uniform00
import Levine.RankSevenData.Core02Uniform01
import Levine.RankSevenData.PriceProfile
namespace Levine.RankSeven.Data.Core02

open CutSpace LowSigned CoreProfile

def exceptional : List (Fin 1 × Fin 8) := [(0, 7)]
theorem easy (g : Fin 1) (i : Fin 8) (ok : (g,i)∉exceptional) :
    Pays 2 (layout g) ArchiveCore02.loc Chart02.p Chart02.r (Chart02.rep i) := by
  fin_cases g <;> fin_cases i
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S000.P00R00_fits S000.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S001.P00R01_fits S001.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S002.P00R02_fits S002.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S003.P00R03_fits S003.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S004.P00R04_fits S004.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S005.P00R05_fits S005.small
  · exact uniform_pays 2 _ ArchiveCore02.loc Chart02.p Chart02.r Chart02.positions _ _ S006.P00R06_fits S006.small
  · exact (ok (by decide)).elim

end Levine.RankSeven.Data.Core02
