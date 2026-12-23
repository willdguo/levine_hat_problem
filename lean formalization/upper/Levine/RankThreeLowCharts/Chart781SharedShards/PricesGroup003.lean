import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 40511 40517 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40511 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 40517 40523 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40517 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 40511 40523 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 40523 40529 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40523 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 40529 40535 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40529 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 40523 40535 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 40535 40541 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40535 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 40541 40547 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40541 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 40535 40547 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart781
