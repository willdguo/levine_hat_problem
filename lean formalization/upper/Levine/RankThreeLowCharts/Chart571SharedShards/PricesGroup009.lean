import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 34061 34067 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34061 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 34067 34073 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34067 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 34061 34073 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 34073 34079 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34073 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 34079 34085 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34079 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 34073 34085 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 34085 34091 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34085 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 34091 34097 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34091 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 34085 34097 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart571
