import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 1140 1146 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1140 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 1146 1152 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1146 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 1140 1152 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 1152 1158 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1152 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 1158 1164 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1158 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 1152 1164 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 1164 1170 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1164 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 1170 1176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1170 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 1164 1176 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart5
