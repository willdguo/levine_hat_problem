import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 44077 44083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44077 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 44083 44089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44083 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 44077 44089 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 44089 44095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44089 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 44095 44101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44095 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 44089 44101 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 44101 44107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44101 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 44107 44113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44107 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 44101 44113 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart974
