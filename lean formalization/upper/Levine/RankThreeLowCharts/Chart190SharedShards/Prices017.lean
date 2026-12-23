import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart190
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile17_0 : Holds RankThreeCachedPrices.test 15996 16002 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15996 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 16002 16008 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 16002 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 15996 16008 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart190
