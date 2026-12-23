import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart100
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds RankThreeCachedPrices.test 10732 10738 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10732 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 10738 10744 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10738 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 10732 10744 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart100
