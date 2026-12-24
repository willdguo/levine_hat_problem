import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 5626 5632 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5626 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 5632 5638 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5632 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 5626 5638 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 5638 5644 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5638 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 5644 5650 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5644 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 5638 5650 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 5650 5656 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5650 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 5656 5662 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5656 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 5650 5662 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart56
