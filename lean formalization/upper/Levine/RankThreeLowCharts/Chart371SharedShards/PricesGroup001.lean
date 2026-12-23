import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 22015 22021 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22015 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 22021 22027 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22021 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 22015 22027 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 22027 22033 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22027 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 22033 22039 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22033 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 22027 22039 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 22039 22045 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22039 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 22045 22051 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22045 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 22039 22051 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart371
