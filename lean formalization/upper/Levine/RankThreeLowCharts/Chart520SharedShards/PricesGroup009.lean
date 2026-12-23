import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 31569 31575 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31569 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 31575 31581 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31575 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 31569 31581 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 31581 31587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31581 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 31587 31589 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31587 2 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 31581 31589 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

end Levine.RankThreeLowCharts.Chart520
