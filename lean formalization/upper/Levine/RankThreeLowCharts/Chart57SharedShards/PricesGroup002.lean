import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 5800 5806 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5800 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 5806 5812 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5806 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 5800 5812 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 5812 5818 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5812 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 5818 5824 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5818 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 5812 5824 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 5824 5830 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5824 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 5830 5836 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5830 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 5824 5836 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart57
