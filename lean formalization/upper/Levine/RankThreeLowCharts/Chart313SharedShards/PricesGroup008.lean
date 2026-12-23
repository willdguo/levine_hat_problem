import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 20893 20899 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20893 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 20899 20905 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20899 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 20893 20905 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 20905 20911 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20905 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 20911 20917 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20911 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 20905 20917 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 20917 20923 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20917 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 20923 20928 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20923 5 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 20917 20928 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart313
