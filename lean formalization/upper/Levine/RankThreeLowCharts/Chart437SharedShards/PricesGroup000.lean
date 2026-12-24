import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 25708 25714 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25708 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 25714 25720 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25714 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 25708 25720 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 25720 25726 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25720 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 25726 25732 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25726 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 25720 25732 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 25732 25738 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25732 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 25738 25744 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25738 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 25732 25744 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart437
