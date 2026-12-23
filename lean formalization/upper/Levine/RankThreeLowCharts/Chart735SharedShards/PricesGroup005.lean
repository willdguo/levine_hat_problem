import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 39183 39189 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39183 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 39189 39195 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39189 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 39183 39195 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 39195 39201 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39195 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 39201 39207 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39201 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 39195 39207 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 39207 39213 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39207 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 39213 39219 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39213 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 39207 39219 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart735
