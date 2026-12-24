import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 1212 1218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1212 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 1218 1224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1218 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 1212 1224 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 1224 1230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1224 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 1230 1236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1230 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 1224 1236 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 1236 1242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1236 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 1242 1248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1242 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 1236 1248 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart5
