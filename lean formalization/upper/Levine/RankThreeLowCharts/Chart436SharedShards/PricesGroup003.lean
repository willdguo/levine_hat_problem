import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 25149 25155 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25149 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 25155 25161 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25155 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 25149 25161 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 25161 25167 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25161 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 25167 25173 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25167 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 25161 25173 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 25173 25179 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25173 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 25179 25185 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25179 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 25173 25185 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart436
