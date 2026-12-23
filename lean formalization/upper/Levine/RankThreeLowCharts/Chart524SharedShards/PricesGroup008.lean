import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 32239 32245 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32239 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 32245 32251 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32245 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 32239 32251 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 32251 32257 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32251 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 32257 32263 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32257 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 32251 32263 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 32263 32269 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32263 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 32269 32275 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32269 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 32263 32275 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart524
