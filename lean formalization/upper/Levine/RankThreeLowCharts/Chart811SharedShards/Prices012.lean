import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart811
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 41717 41723 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41717 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 41723 41729 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41723 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 41717 41729 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart811
