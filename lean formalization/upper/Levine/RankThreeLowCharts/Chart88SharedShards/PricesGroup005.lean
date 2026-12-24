import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 9520 9526 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9520 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 9526 9532 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9526 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 9520 9532 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 9532 9538 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9532 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 9538 9544 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9538 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 9532 9544 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 9544 9550 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9544 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 9550 9556 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9550 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 9544 9556 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart88
