import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 5254 5260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5254 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 5260 5266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5260 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 5254 5266 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 5266 5272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5266 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 5272 5278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5272 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 5266 5278 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 5278 5284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5278 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 5284 5290 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5284 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 5278 5290 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart55
