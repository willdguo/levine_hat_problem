import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 40727 40733 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40727 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 40733 40739 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40733 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 40727 40739 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 40739 40745 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40739 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 40745 40751 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40745 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 40739 40751 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 40751 40757 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40751 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 40757 40763 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40757 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 40751 40763 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart781
