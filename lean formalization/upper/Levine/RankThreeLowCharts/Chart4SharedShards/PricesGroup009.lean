import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 738 744 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 738 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 744 750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 744 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 738 750 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 750 756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 750 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 756 762 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 756 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 750 762 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 762 768 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 762 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 768 774 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 768 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 762 774 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart4
