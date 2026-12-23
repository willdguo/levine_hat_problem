import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 40547 40553 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40547 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 40553 40559 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40553 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 40547 40559 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 40559 40565 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40559 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 40565 40571 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40565 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 40559 40571 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 40571 40577 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40571 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 40577 40583 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40577 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 40571 40583 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart781
