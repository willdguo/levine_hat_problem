import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 9065 9071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9065 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 9071 9077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9071 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 9065 9077 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 9077 9083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9077 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 9083 9089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9083 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 9077 9089 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 9089 9095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9089 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 9095 9101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9095 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 9089 9101 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart84
