import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 32471 32477 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32471 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 32477 32483 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32477 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 32471 32483 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 32483 32489 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32483 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 32489 32495 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32489 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 32483 32495 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 32495 32501 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32495 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 32501 32507 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32501 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 32495 32507 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart550
