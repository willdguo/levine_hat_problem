import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 2498 2504 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2498 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 2504 2510 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2504 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 2498 2510 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 2510 2516 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2510 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 2516 2522 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2516 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 2510 2522 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 2522 2528 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2522 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 2528 2534 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2528 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 2522 2534 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart23
