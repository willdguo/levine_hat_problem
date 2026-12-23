import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 39695 39701 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39695 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 39701 39707 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39701 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 39695 39707 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 39707 39713 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39707 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 39713 39719 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39713 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 39707 39719 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 39719 39721 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39719 2 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 39719 39721 :=
  tile29_0

end Levine.RankThreeLowCharts.Chart739
