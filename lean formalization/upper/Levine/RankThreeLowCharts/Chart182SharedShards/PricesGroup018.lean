import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile54_0 : Holds RankThreeCachedPrices.test 14818 14824 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14818 6 (by kernel_check_true)

private theorem tile54_1 : Holds RankThreeCachedPrices.test 14824 14830 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14824 6 (by kernel_check_true)

theorem pricesRange54 : Holds RankThreeCachedPrices.test 14818 14830 :=
  (SpaceCensus.CensusTable.join tile54_0 tile54_1)

private theorem tile55_0 : Holds RankThreeCachedPrices.test 14830 14836 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14830 6 (by kernel_check_true)

private theorem tile55_1 : Holds RankThreeCachedPrices.test 14836 14842 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14836 6 (by kernel_check_true)

theorem pricesRange55 : Holds RankThreeCachedPrices.test 14830 14842 :=
  (SpaceCensus.CensusTable.join tile55_0 tile55_1)

private theorem tile56_0 : Holds RankThreeCachedPrices.test 14842 14848 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14842 6 (by kernel_check_true)

private theorem tile56_1 : Holds RankThreeCachedPrices.test 14848 14854 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14848 6 (by kernel_check_true)

theorem pricesRange56 : Holds RankThreeCachedPrices.test 14842 14854 :=
  (SpaceCensus.CensusTable.join tile56_0 tile56_1)

end Levine.RankThreeLowCharts.Chart182
