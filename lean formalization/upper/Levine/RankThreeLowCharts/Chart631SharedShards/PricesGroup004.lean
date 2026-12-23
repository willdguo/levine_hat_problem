import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 35774 35780 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35774 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 35780 35786 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35780 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 35774 35786 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 35786 35792 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35786 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 35792 35798 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35792 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 35786 35798 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 35798 35804 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35798 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 35804 35810 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35804 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 35798 35810 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart631
