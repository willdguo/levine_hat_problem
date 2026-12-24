import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 27777 27783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27777 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 27783 27789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27783 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 27777 27789 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 27789 27795 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27789 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 27795 27801 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27795 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 27789 27801 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 27801 27807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27801 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 27807 27813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27807 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 27801 27813 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart465
