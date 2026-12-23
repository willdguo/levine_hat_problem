import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 12128 12134 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12128 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 12134 12140 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12134 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 12128 12140 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 12140 12146 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12140 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 12146 12152 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12146 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 12140 12152 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 12152 12158 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12152 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 12158 12164 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12158 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 12152 12164 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart140
