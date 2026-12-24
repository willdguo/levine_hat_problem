import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 25329 25335 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25329 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 25335 25341 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25335 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 25329 25341 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 25341 25347 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25341 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 25347 25353 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25347 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 25341 25353 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 25353 25359 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25353 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 25359 25365 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25359 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 25353 25365 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart436
