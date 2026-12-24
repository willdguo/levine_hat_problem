import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile42_0 : Holds RankThreeCachedPrices.test 8262 8268 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8262 6 (by kernel_check_true)

private theorem tile42_1 : Holds RankThreeCachedPrices.test 8268 8274 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8268 6 (by kernel_check_true)

theorem pricesRange42 : Holds RankThreeCachedPrices.test 8262 8274 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds RankThreeCachedPrices.test 8274 8280 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8274 6 (by kernel_check_true)

private theorem tile43_1 : Holds RankThreeCachedPrices.test 8280 8286 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8280 6 (by kernel_check_true)

theorem pricesRange43 : Holds RankThreeCachedPrices.test 8274 8286 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

private theorem tile44_0 : Holds RankThreeCachedPrices.test 8286 8292 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8286 6 (by kernel_check_true)

private theorem tile44_1 : Holds RankThreeCachedPrices.test 8292 8295 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8292 3 (by kernel_check_true)

theorem pricesRange44 : Holds RankThreeCachedPrices.test 8286 8295 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

end Levine.RankThreeLowCharts.Chart78
