import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 1248 1254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1248 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 1254 1260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1254 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 1248 1260 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 1260 1266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1260 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 1266 1272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1266 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 1260 1272 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 1272 1278 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1272 6 (by kernel_check_true)

private theorem tile38_1 : Holds RankThreeCachedPrices.test 1278 1284 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1278 6 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 1272 1284 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

end Levine.RankThreeLowCharts.Chart5
