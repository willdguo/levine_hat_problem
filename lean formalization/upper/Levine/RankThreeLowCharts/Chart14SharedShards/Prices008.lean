import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart14
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds RankThreeCachedPrices.test 2010 2014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2010 4 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 2010 2014 :=
  tile8_0

end Levine.RankThreeLowCharts.Chart14
