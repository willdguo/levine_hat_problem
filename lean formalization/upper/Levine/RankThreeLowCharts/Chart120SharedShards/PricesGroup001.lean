import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 11236 11242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11236 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 11242 11248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11242 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 11236 11248 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 11248 11254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11248 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 11254 11260 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11254 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 11248 11260 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 11260 11266 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11260 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 11266 11272 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11266 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 11260 11272 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart120
