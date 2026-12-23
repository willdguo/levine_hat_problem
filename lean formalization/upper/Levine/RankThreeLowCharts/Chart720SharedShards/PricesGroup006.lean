import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 38524 38530 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38524 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 38530 38536 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38530 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 38524 38536 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 38536 38542 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38536 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 38542 38548 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38542 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 38536 38548 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 38548 38554 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38548 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 38554 38560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38554 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 38548 38560 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart720
