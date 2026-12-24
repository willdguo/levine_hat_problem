import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 24581 24587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24581 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 24587 24593 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24587 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 24581 24593 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 24593 24599 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24593 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 24599 24605 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24599 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 24593 24605 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 24605 24611 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24605 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 24611 24617 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24611 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 24605 24617 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart435
