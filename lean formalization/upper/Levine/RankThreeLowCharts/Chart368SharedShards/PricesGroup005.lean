import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 21436 21442 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21436 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 21442 21448 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21442 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 21436 21448 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 21448 21454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21448 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 21454 21460 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21454 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 21448 21460 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 21460 21466 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21460 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 21466 21472 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21466 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 21460 21472 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart368
