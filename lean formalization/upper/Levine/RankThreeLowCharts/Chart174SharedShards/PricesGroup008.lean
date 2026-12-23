import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 13964 13970 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13964 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 13970 13976 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13970 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 13964 13976 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 13976 13982 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13976 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 13982 13988 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13982 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 13976 13988 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 13988 13994 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13988 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 13994 14000 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13994 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 13988 14000 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart174
