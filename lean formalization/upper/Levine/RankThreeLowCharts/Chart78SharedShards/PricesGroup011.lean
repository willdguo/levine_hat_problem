import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 8154 8160 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8154 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 8160 8166 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8160 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 8154 8166 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 8166 8172 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8166 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 8172 8178 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8172 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 8166 8178 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 8178 8184 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8178 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 8184 8190 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8184 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 8178 8190 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart78
