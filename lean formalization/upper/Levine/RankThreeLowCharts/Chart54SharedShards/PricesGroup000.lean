import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 4549 4555 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4549 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 4555 4561 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4555 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 4549 4561 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 4561 4567 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4561 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 4567 4573 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4567 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 4561 4573 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 4573 4579 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4573 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 4579 4585 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4579 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 4573 4585 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart54
