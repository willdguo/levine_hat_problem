import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart609
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 35024 35030 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35024 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 35030 35036 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35030 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 35024 35036 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart609
