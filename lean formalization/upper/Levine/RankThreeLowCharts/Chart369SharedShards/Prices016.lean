import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart369
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds RankThreeCachedPrices.test 21863 21869 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21863 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 21863 21869 :=
  tile16_0

end Levine.RankThreeLowCharts.Chart369
