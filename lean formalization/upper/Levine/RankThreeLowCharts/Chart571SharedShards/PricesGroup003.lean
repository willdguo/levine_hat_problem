import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 33845 33851 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33845 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 33851 33857 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33851 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 33845 33857 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 33857 33863 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33857 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 33863 33869 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33863 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 33857 33869 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 33869 33875 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33869 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 33875 33881 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33875 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 33869 33881 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart571
