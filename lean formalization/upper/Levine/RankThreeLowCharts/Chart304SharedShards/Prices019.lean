import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart304
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile19_0 : Holds RankThreeCachedPrices.test 19527 19533 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19527 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 19533 19539 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19533 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 19527 19539 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart304
