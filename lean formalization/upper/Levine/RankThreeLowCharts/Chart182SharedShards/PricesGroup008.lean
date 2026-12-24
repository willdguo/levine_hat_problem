import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 14458 14464 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14458 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 14464 14470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14464 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 14458 14470 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 14470 14476 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14470 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 14476 14482 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14476 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 14470 14482 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 14482 14488 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14482 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 14488 14494 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14488 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 14482 14494 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart182
