import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 342 348 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 342 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 348 354 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 348 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 342 354 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 354 360 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 354 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 360 366 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 360 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 354 366 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 366 372 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 366 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 372 378 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 372 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 366 378 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart2
