import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 40439 40445 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40439 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 40445 40451 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40445 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 40439 40451 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 40451 40457 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40451 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 40457 40463 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40457 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 40451 40463 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 40463 40469 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40463 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 40469 40475 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40469 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 40463 40475 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart781
