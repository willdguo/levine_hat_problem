import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart304
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds RankThreeCachedPrices.test 19539 19545 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19539 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 19545 19549 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 19545 4 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 19539 19549 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart304
