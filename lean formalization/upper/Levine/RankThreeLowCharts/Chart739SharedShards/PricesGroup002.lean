import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 39443 39449 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39443 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 39449 39455 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39449 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 39443 39455 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 39455 39461 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39455 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 39461 39467 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39461 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 39455 39467 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 39467 39473 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39467 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 39473 39479 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39473 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 39467 39479 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart739
