import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart811
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 41669 41675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41669 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 41675 41681 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41675 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 41669 41681 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart811
