import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 6052 6058 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6052 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 6058 6064 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6058 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 6052 6064 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 6064 6070 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6064 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 6070 6076 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6070 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 6064 6076 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 6076 6082 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6076 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 6082 6088 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6082 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 6076 6088 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart57
