import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 22981 22987 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22981 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 22987 22993 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22987 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 22981 22993 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 22993 22999 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22993 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 22999 23005 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22999 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 22993 23005 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 23005 23011 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23005 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 23011 23017 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23011 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 23005 23017 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart376
