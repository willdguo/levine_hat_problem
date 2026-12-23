import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 21580 21586 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21580 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 21586 21592 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21586 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 21580 21592 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 21592 21598 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21592 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 21598 21604 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21598 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 21592 21604 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 21604 21610 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21604 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 21610 21616 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21610 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 21604 21616 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart368
