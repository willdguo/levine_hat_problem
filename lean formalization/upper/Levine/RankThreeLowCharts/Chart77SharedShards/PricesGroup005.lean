import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 7362 7368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7362 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 7368 7374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7368 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 7362 7374 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 7374 7380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7374 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 7380 7386 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7380 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 7374 7386 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 7386 7392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7386 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 7392 7398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7392 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 7386 7398 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart77
