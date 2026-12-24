import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 5218 5224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5218 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 5224 5230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5224 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 5218 5230 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 5230 5236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5230 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 5236 5242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5236 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 5230 5242 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 5242 5248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5242 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 5248 5254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5248 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 5242 5254 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart55
