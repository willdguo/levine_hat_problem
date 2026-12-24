import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart0
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 0 6 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 0 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 6 12 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 0 12 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 12 18 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 18 24 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 12 24 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 24 30 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 30 36 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 30 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 24 36 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart0
