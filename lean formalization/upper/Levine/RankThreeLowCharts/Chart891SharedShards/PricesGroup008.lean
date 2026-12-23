import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 43006 43012 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43006 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 43012 43018 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43012 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 43006 43018 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 43018 43024 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43018 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 43024 43030 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43024 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 43018 43030 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 43030 43036 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43030 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 43030 43036 :=
  tile26_0

end Levine.RankThreeLowCharts.Chart891
