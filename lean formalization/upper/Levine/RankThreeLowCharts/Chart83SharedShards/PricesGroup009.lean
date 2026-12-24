import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 8811 8817 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8811 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 8817 8823 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8817 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 8811 8823 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 8823 8829 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8823 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 8829 8835 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8829 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 8823 8835 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 8835 8841 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8835 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 8841 8847 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8841 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 8835 8847 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart83
