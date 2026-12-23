import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 35702 35708 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35702 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 35708 35714 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35708 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 35702 35714 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 35714 35720 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35714 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 35720 35726 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35720 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 35714 35726 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 35726 35732 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35726 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 35732 35738 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35732 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 35726 35738 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart631
