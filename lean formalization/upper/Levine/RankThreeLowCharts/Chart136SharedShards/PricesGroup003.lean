import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 11639 11645 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11639 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 11645 11651 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11645 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 11639 11651 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 11651 11657 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11651 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 11657 11663 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11657 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 11651 11663 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 11663 11669 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11663 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 11669 11675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11669 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 11663 11675 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart136
