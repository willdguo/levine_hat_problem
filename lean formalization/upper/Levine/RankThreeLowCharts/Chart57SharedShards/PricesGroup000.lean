import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 5728 5734 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5728 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 5734 5740 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5734 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 5728 5740 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 5740 5746 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5740 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 5746 5752 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5746 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 5740 5752 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 5752 5758 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5752 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 5758 5764 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5758 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 5752 5764 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart57
