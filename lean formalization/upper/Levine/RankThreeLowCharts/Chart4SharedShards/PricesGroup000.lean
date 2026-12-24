import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 414 420 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 414 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 420 426 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 420 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 414 426 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 426 432 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 426 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 432 438 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 432 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 426 438 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 438 444 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 438 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 444 450 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 444 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 438 450 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart4
