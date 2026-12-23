import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 39757 39763 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39757 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 39763 39769 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39763 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 39757 39769 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 39769 39775 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39769 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 39775 39781 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39775 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 39769 39781 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 39781 39787 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39781 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 39787 39793 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39787 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 39781 39793 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart747
