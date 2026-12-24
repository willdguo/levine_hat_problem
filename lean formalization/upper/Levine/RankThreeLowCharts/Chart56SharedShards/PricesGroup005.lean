import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 5482 5488 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5482 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 5488 5494 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5488 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 5482 5494 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 5494 5500 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5494 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 5500 5506 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5500 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 5494 5506 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 5506 5512 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5506 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 5512 5518 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5512 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 5506 5518 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart56
