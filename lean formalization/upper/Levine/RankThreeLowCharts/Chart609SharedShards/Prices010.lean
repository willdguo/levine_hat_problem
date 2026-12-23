import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart609
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds RankThreeCachedPrices.test 35000 35006 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35000 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 35006 35012 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35006 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 35000 35012 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart609
