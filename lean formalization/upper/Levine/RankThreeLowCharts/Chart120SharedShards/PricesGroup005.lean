import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 11380 11386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11380 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 11386 11392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11386 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 11380 11392 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 11392 11398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11392 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 11398 11404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11398 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 11392 11404 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 11404 11410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11404 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 11410 11416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11410 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 11404 11416 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart120
