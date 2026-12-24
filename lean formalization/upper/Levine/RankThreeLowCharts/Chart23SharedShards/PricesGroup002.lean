import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 2354 2360 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2354 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 2360 2366 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2360 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 2354 2366 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 2366 2372 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2366 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 2372 2378 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2372 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 2366 2378 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 2378 2384 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2378 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 2384 2390 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2384 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 2378 2390 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart23
