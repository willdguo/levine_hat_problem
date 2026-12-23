import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart308
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 20073 20079 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20073 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 20079 20085 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20079 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 20073 20085 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart308
