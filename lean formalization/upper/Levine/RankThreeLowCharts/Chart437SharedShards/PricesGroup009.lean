import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 26032 26038 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26032 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 26038 26044 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26038 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 26032 26044 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 26044 26050 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26044 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 26050 26056 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26050 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 26044 26056 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 26056 26062 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26056 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 26062 26068 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26062 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 26056 26068 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart437
