import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 42718 42724 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42718 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 42724 42730 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42724 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 42718 42730 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 42730 42736 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42730 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 42736 42742 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42736 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 42730 42742 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 42742 42748 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42742 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 42748 42754 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42748 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 42742 42754 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart891
