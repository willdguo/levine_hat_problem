import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds RankThreeCachedPrices.test 39659 39665 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39659 6 (by kernel_check_true)

private theorem tile24_1 : Holds RankThreeCachedPrices.test 39665 39671 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39665 6 (by kernel_check_true)

theorem pricesRange24 : Holds RankThreeCachedPrices.test 39659 39671 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds RankThreeCachedPrices.test 39671 39677 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39671 6 (by kernel_check_true)

private theorem tile25_1 : Holds RankThreeCachedPrices.test 39677 39683 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39677 6 (by kernel_check_true)

theorem pricesRange25 : Holds RankThreeCachedPrices.test 39671 39683 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds RankThreeCachedPrices.test 39683 39689 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39683 6 (by kernel_check_true)

private theorem tile26_1 : Holds RankThreeCachedPrices.test 39689 39695 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39689 6 (by kernel_check_true)

theorem pricesRange26 : Holds RankThreeCachedPrices.test 39683 39695 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

end Levine.RankThreeLowCharts.Chart739
