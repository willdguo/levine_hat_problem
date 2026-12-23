import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 38049 38055 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38049 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 38055 38061 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38055 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 38049 38061 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 38061 38067 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38061 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 38067 38073 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38067 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 38061 38073 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 38073 38079 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38073 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 38079 38085 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38079 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 38073 38085 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart706
