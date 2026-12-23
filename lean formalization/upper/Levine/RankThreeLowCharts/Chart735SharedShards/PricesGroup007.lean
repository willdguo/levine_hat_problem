import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 39255 39261 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39255 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 39261 39267 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39261 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 39255 39267 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 39267 39273 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39267 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 39273 39279 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39273 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 39267 39279 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 39279 39285 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39279 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 39285 39291 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39285 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 39279 39291 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart735
