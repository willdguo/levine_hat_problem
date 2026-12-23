import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 34025 34031 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34025 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 34031 34037 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34031 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 34025 34037 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 34037 34043 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34037 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 34043 34049 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34043 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 34037 34049 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 34049 34055 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34049 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 34055 34061 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34055 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 34049 34061 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart571
