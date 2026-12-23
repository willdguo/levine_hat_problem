import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 21328 21334 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21328 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 21334 21340 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21334 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 21328 21340 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 21340 21346 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21340 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 21346 21352 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21346 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 21340 21352 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 21352 21358 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21352 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 21358 21364 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21358 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 21352 21364 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart368
