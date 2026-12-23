import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 38632 38638 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38632 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 38638 38644 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38638 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 38632 38644 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 38644 38650 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38644 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 38650 38656 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38650 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 38644 38656 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 38656 38662 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38656 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 38662 38668 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38662 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 38656 38668 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart720
