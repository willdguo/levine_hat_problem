import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart990
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 44744 44750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44744 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 44750 44756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44750 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 44744 44756 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart990
