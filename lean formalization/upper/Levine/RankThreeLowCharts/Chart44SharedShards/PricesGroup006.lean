import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 3490 3496 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3490 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 3496 3502 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3496 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 3490 3502 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 3502 3508 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3502 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 3508 3514 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3508 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 3502 3514 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 3514 3520 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3514 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 3520 3526 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3520 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 3514 3526 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart44
