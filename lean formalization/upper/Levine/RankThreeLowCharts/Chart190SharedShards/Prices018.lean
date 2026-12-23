import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart190
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 16008 16014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16008 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 16014 16020 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16014 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 16008 16020 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart190
