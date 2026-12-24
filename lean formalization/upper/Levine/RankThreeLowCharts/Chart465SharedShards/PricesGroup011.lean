import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 28137 28143 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28137 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 28143 28149 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28143 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 28137 28149 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 28149 28155 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28149 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 28155 28161 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28155 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 28149 28161 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 28161 28163 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 28161 2 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 28161 28163 :=
  tile35_0

end Levine.RankThreeLowCharts.Chart465
