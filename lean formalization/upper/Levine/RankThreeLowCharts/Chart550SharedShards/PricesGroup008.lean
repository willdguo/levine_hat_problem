import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 32759 32765 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32759 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 32765 32771 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32765 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 32759 32771 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 32771 32777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32771 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 32777 32783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32777 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 32771 32783 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 32783 32789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32783 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 32789 32795 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32789 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 32783 32795 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart550
