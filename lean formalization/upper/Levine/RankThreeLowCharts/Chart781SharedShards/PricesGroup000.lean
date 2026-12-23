import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 40403 40409 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40403 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 40409 40415 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40409 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 40403 40415 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 40415 40421 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40415 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 40421 40427 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40421 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 40415 40427 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 40427 40433 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40427 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 40433 40439 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40433 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 40427 40439 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart781
