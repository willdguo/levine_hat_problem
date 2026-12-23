import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 20605 20611 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20605 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 20611 20617 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20611 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 20605 20617 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 20617 20623 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20617 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 20623 20629 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20623 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 20617 20629 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 20629 20635 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20629 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 20635 20641 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20635 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 20629 20641 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart313
