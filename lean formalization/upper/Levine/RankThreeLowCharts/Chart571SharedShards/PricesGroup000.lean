import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 33737 33743 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33737 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 33743 33749 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33743 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 33737 33749 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 33749 33755 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33749 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 33755 33761 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33755 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 33749 33761 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 33761 33767 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33761 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 33767 33773 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33767 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 33761 33773 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart571
