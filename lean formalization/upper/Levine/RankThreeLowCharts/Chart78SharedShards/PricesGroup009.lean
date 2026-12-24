import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 8082 8088 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8082 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 8088 8094 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8088 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 8082 8094 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 8094 8100 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8094 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 8100 8106 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8100 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 8094 8106 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 8106 8112 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8106 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 8112 8118 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8112 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 8106 8118 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart78
