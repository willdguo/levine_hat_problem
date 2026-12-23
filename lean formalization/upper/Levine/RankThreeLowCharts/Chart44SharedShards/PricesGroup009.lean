import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile27_0 : Holds RankThreeCachedPrices.test 3598 3604 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3598 6 (by kernel_check_true)

private theorem tile27_1 : Holds RankThreeCachedPrices.test 3604 3610 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3604 6 (by kernel_check_true)

theorem pricesRange27 : Holds RankThreeCachedPrices.test 3598 3610 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

private theorem tile28_0 : Holds RankThreeCachedPrices.test 3610 3616 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3610 6 (by kernel_check_true)

private theorem tile28_1 : Holds RankThreeCachedPrices.test 3616 3622 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3616 6 (by kernel_check_true)

theorem pricesRange28 : Holds RankThreeCachedPrices.test 3610 3622 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds RankThreeCachedPrices.test 3622 3628 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3622 6 (by kernel_check_true)

private theorem tile29_1 : Holds RankThreeCachedPrices.test 3628 3634 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3628 6 (by kernel_check_true)

theorem pricesRange29 : Holds RankThreeCachedPrices.test 3622 3634 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

end Levine.RankThreeLowCharts.Chart44
