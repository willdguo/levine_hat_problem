import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 6016 6022 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6016 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 6022 6028 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6022 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 6016 6028 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 6028 6034 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6028 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 6034 6040 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6034 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 6028 6040 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 6040 6046 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6040 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 6046 6052 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6046 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 6040 6052 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart57
