import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 25437 25443 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25437 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 25443 25449 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25443 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 25437 25449 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 25449 25455 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25449 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 25455 25461 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25455 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 25449 25461 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 25461 25467 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25461 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 25467 25473 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25467 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 25461 25473 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart436
