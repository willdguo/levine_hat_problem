import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 23017 23023 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23017 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 23023 23029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23023 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 23017 23029 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 23029 23035 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23029 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 23035 23041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23035 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 23029 23041 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 23041 23047 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23041 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 23047 23053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23047 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 23041 23053 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart376
