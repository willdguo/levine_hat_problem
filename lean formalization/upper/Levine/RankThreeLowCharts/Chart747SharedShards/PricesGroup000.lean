import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 39721 39727 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39721 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 39727 39733 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39727 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 39721 39733 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 39733 39739 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39733 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 39739 39745 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39739 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 39733 39745 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 39745 39751 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39745 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 39751 39757 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39751 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 39745 39757 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart747
