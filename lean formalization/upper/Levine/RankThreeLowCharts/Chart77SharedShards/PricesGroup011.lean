import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 7578 7584 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7578 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 7584 7590 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7584 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 7578 7590 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 7590 7596 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7590 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 7596 7602 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7596 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 7590 7602 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 7602 7608 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7602 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 7608 7614 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7608 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 7602 7614 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart77
