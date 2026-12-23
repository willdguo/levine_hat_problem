import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 16336 16342 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16336 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 16342 16348 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16342 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 16336 16348 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 16348 16354 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16348 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 16354 16360 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16354 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 16348 16360 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 16360 16366 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16360 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 16366 16372 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16366 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 16360 16372 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart197
