import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile45_0 : Holds RankThreeCachedPrices.test 25581 25587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25581 6 (by kernel_check_true)

private theorem tile45_1 : Holds RankThreeCachedPrices.test 25587 25593 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25587 6 (by kernel_check_true)

theorem pricesRange45 : Holds RankThreeCachedPrices.test 25581 25593 :=
  (SpaceCensus.CensusTable.join tile45_0 tile45_1)

private theorem tile46_0 : Holds RankThreeCachedPrices.test 25593 25599 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25593 6 (by kernel_check_true)

private theorem tile46_1 : Holds RankThreeCachedPrices.test 25599 25605 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25599 6 (by kernel_check_true)

theorem pricesRange46 : Holds RankThreeCachedPrices.test 25593 25605 :=
  (SpaceCensus.CensusTable.join tile46_0 tile46_1)

private theorem tile47_0 : Holds RankThreeCachedPrices.test 25605 25611 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25605 6 (by kernel_check_true)

private theorem tile47_1 : Holds RankThreeCachedPrices.test 25611 25617 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25611 6 (by kernel_check_true)

theorem pricesRange47 : Holds RankThreeCachedPrices.test 25605 25617 :=
  (SpaceCensus.CensusTable.join tile47_0 tile47_1)

end Levine.RankThreeLowCharts.Chart436
