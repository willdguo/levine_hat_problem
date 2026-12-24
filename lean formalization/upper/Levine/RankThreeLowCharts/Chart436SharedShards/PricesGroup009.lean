import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 25365 25371 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25365 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 25371 25377 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25371 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 25365 25377 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 25377 25383 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25377 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 25383 25389 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25383 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 25377 25389 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 25389 25395 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25389 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 25395 25401 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25395 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 25389 25401 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart436
