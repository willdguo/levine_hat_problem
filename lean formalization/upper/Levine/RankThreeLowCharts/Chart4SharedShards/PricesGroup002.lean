import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 486 492 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 486 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 492 498 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 492 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 486 498 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 498 504 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 498 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 504 510 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 504 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 498 510 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 510 516 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 510 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 516 522 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 516 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 510 522 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart4
