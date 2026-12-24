import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 126 132 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 126 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 132 138 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 132 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 126 138 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 138 144 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 138 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 144 150 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 144 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 138 150 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 150 156 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 150 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 156 162 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 156 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 150 162 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart2
