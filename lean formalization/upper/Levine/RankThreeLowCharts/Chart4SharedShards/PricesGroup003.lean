import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 522 528 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 522 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 528 534 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 528 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 522 534 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 534 540 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 534 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 540 546 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 540 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 534 546 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 546 552 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 546 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 552 558 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 552 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 546 558 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart4
