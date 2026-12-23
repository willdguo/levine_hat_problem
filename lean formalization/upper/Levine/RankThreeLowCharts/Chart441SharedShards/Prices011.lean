import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart441
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds RankThreeCachedPrices.test 27042 27048 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27042 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 27048 27053 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27048 5 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 27042 27053 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart441
