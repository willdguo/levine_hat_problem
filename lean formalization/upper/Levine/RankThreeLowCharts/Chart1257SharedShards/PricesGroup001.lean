import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 47552 47558 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47552 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 47558 47564 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47558 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 47552 47564 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 47564 47570 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47564 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 47570 47576 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47570 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 47564 47576 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 47576 47582 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47576 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 47582 47588 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47582 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 47576 47588 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart1257
