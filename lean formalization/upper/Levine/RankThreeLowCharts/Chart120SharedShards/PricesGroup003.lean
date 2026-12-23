import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 11308 11314 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11308 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 11314 11320 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11314 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 11308 11320 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 11320 11326 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11320 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 11326 11332 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11326 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 11320 11332 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 11332 11338 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11332 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 11338 11344 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11338 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 11332 11344 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart120
