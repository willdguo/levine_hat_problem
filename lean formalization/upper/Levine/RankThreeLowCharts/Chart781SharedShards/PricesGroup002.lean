import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 40475 40481 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40475 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 40481 40487 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40481 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 40475 40487 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 40487 40493 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40487 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 40493 40499 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40493 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 40487 40499 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 40499 40505 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40499 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 40505 40511 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40505 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 40499 40511 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart781
