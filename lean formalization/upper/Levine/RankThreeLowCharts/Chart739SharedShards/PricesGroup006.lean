import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 39587 39593 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39587 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 39593 39599 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39593 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 39587 39599 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 39599 39605 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39599 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 39605 39611 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39605 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 39599 39611 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 39611 39617 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39611 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 39617 39623 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39617 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 39611 39623 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart739
