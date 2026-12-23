import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart811
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds RankThreeCachedPrices.test 41633 41639 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41633 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 41639 41645 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41639 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 41633 41645 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart811
