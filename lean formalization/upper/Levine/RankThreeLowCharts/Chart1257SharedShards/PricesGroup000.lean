import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 47516 47522 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47516 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 47522 47528 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47522 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 47516 47528 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 47528 47534 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47528 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 47534 47540 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47534 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 47528 47540 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 47540 47546 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47540 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 47546 47552 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47546 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 47540 47552 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1257
