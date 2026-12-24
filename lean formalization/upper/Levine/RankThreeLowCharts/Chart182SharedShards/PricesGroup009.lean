import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 14494 14500 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14494 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 14500 14506 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14500 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 14494 14506 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 14506 14512 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14506 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 14512 14518 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14512 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 14506 14518 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 14518 14524 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14518 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 14524 14530 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14524 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 14518 14530 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart182
