import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 996 1002 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 996 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 1002 1008 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1002 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 996 1008 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 1008 1014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1008 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 1014 1020 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1014 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 1008 1020 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 1020 1026 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1020 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 1026 1032 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1026 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 1020 1032 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart5
