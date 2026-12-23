import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 3454 3460 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3454 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 3460 3466 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3460 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 3454 3466 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 3466 3472 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3466 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 3472 3478 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3472 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 3466 3478 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 3478 3484 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3478 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 3484 3490 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3484 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 3478 3490 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart44
