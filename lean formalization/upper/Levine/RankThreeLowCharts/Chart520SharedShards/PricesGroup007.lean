import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 31497 31503 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31497 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 31503 31509 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31503 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 31497 31509 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 31509 31515 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31509 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 31515 31521 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31515 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 31509 31521 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 31521 31527 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31521 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 31527 31533 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31527 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 31521 31533 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart520
