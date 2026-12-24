import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 26104 26110 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26104 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 26110 26116 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26110 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 26104 26116 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 26116 26122 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26116 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 26122 26128 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26122 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 26116 26128 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 26128 26134 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26128 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 26134 26140 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26134 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 26128 26140 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart437
