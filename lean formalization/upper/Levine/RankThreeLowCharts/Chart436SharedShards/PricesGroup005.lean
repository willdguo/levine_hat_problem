import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 25221 25227 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25221 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 25227 25233 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25227 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 25221 25233 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 25233 25239 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25233 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 25239 25245 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25239 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 25233 25245 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 25245 25251 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25245 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 25251 25257 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25251 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 25245 25257 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart436
