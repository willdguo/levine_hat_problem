import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 8487 8493 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8487 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 8493 8499 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8493 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 8487 8499 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 8499 8505 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8499 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 8505 8511 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8505 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 8499 8511 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 8511 8517 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8511 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 8517 8523 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8517 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 8511 8523 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart83
