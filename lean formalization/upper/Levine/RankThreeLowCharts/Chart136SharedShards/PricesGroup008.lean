import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 11819 11825 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11819 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 11825 11831 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11825 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 11819 11831 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 11831 11837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11831 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 11837 11843 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11837 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 11831 11843 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 11843 11849 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11843 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 11849 11855 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11849 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 11843 11855 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart136
