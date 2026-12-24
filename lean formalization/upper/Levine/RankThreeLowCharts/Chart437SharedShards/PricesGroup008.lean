import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 25996 26002 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25996 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 26002 26008 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26002 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 25996 26008 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 26008 26014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26008 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 26014 26020 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26014 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 26008 26020 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 26020 26026 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26020 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 26026 26032 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26026 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 26020 26032 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart437
