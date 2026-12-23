import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 22051 22057 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22051 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 22057 22063 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22057 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 22051 22063 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 22063 22069 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22063 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 22069 22075 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22069 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 22063 22075 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 22075 22081 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22075 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 22081 22087 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22081 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 22075 22087 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart371
