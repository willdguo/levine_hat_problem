import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile54_0 : Holds RankThreeCachedPrices.test 25689 25695 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25689 6 (by kernel_check_true)

private theorem tile54_1 : Holds RankThreeCachedPrices.test 25695 25701 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25695 6 (by kernel_check_true)

theorem pricesRange54 : Holds RankThreeCachedPrices.test 25689 25701 :=
  (SpaceCensus.CensusTable.join tile54_0 tile54_1)

private theorem tile55_0 : Holds RankThreeCachedPrices.test 25701 25707 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25701 6 (by kernel_check_true)

private theorem tile55_1 : Holds RankThreeCachedPrices.test 25707 25708 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25707 1 (by kernel_check_true)

theorem pricesRange55 : Holds RankThreeCachedPrices.test 25701 25708 :=
  (SpaceCensus.CensusTable.join tile55_0 tile55_1)

end Levine.RankThreeLowCharts.Chart436
