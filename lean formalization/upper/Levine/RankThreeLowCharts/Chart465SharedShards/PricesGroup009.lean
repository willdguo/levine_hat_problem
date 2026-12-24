import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 28065 28071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28065 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 28071 28077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28071 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 28065 28077 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 28077 28083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28077 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 28083 28089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28083 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 28077 28089 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 28089 28095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28089 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 28095 28101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28095 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 28089 28101 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart465
