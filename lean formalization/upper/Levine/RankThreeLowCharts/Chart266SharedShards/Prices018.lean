import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart266
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 18531 18537 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18531 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 18537 18541 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 18537 4 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 18531 18541 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart266
