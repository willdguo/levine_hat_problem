import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 21652 21658 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21652 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 21658 21664 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21658 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 21652 21664 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 21664 21670 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21664 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 21670 21671 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21670 1 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 21664 21671 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

end Levine.RankThreeLowCharts.Chart368
