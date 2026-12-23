import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 38488 38494 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38488 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 38494 38500 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38494 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 38488 38500 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 38500 38506 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38500 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 38506 38512 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38506 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 38500 38512 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 38512 38518 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38512 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 38518 38524 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38518 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 38512 38524 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart720
