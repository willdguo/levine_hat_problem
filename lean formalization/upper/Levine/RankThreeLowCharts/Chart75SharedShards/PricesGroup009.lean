import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 7156 7162 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7156 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 7162 7168 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7162 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 7156 7168 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 7168 7174 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7168 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 7174 7180 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7174 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 7168 7180 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 7180 7182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7180 2 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 7180 7182 :=
  tile29_0

end Levine.RankThreeLowCharts.Chart75
