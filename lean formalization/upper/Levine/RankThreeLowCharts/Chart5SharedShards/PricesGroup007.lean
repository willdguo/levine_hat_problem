import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 1068 1074 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1068 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 1074 1080 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1074 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 1068 1080 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 1080 1086 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1080 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 1086 1092 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1086 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 1080 1092 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 1092 1098 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1092 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 1098 1104 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1098 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 1092 1104 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart5
