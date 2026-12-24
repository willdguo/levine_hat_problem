import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 25113 25119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25113 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 25119 25125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25119 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 25113 25125 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 25125 25131 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25125 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 25131 25137 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25131 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 25125 25137 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 25137 25143 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25137 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 25143 25149 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25143 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 25137 25149 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart436
