import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 378 384 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 378 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 384 390 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 384 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 378 390 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 390 396 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 390 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 396 402 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 396 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 390 402 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 402 408 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 402 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 408 414 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 408 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 402 414 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart2
