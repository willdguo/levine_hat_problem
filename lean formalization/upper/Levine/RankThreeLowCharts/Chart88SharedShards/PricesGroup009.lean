import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 9664 9670 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9664 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 9670 9676 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9670 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 9664 9676 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 9676 9682 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9676 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 9682 9688 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9682 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 9676 9688 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 9688 9694 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9688 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 9694 9700 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9694 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 9688 9700 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart88
