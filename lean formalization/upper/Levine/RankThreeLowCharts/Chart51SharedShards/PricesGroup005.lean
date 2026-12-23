import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 4104 4110 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4104 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 4110 4116 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4110 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 4104 4116 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 4116 4122 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4116 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 4122 4128 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4122 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 4116 4128 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 4128 4134 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4128 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 4134 4140 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4134 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 4128 4140 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart51
