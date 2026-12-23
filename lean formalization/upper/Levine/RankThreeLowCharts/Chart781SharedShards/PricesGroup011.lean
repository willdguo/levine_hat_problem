import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 40799 40805 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40799 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 40805 40811 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40805 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 40799 40811 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 40811 40813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40811 2 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 40811 40813 :=
  tile34_0

end Levine.RankThreeLowCharts.Chart781
