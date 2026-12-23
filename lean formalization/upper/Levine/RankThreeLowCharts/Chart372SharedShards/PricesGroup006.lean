import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 22554 22560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22554 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 22560 22566 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22560 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 22554 22566 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 22566 22572 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22566 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 22572 22578 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22572 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 22566 22578 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 22578 22584 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22578 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 22584 22587 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22584 3 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 22578 22587 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart372
