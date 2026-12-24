import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile39_0 : Holds RankThreeCachedPrices.test 25509 25515 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25509 6 (by kernel_check_true)

private theorem tile39_1 : Holds RankThreeCachedPrices.test 25515 25521 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25515 6 (by kernel_check_true)

theorem pricesRange39 : Holds RankThreeCachedPrices.test 25509 25521 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

private theorem tile40_0 : Holds RankThreeCachedPrices.test 25521 25527 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25521 6 (by kernel_check_true)

private theorem tile40_1 : Holds RankThreeCachedPrices.test 25527 25533 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25527 6 (by kernel_check_true)

theorem pricesRange40 : Holds RankThreeCachedPrices.test 25521 25533 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds RankThreeCachedPrices.test 25533 25539 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25533 6 (by kernel_check_true)

private theorem tile41_1 : Holds RankThreeCachedPrices.test 25539 25545 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25539 6 (by kernel_check_true)

theorem pricesRange41 : Holds RankThreeCachedPrices.test 25533 25545 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

end Levine.RankThreeLowCharts.Chart436
