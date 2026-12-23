import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 4212 4218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4212 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 4218 4224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4218 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 4212 4224 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 4224 4230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4224 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 4230 4233 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4230 3 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 4224 4233 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

end Levine.RankThreeLowCharts.Chart51
