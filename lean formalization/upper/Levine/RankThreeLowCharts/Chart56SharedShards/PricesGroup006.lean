import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 5518 5524 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5518 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 5524 5530 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5524 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 5518 5530 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 5530 5536 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5530 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 5536 5542 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5536 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 5530 5542 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 5542 5548 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5542 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 5548 5554 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5548 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 5542 5554 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart56
