import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 14566 14572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14566 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 14572 14578 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14572 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 14566 14578 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 14578 14584 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14578 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 14584 14590 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14584 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 14578 14590 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 14590 14596 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14590 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 14596 14602 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14596 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 14590 14602 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart182
