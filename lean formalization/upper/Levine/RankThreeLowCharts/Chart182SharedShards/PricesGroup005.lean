import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 14350 14356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14350 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 14356 14362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14356 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 14350 14362 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 14362 14368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14362 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 14368 14374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14368 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 14362 14374 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 14374 14380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14374 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 14380 14386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14380 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 14374 14386 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart182
