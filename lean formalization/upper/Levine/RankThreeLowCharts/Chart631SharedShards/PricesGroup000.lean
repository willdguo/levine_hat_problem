import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 35630 35636 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35630 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 35636 35642 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35636 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 35630 35642 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 35642 35648 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35642 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 35648 35654 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35648 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 35642 35654 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 35654 35660 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35654 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 35660 35666 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35660 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 35654 35666 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart631
