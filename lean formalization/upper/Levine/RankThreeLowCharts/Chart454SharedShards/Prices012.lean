import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart454
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 27601 27607 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27601 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 27607 27613 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27607 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 27601 27613 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart454
