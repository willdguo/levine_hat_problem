import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 13676 13682 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13676 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 13682 13688 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13682 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 13676 13688 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 13688 13694 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13688 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 13694 13700 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13694 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 13688 13700 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 13700 13706 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13700 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 13706 13712 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13706 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 13700 13712 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart174
