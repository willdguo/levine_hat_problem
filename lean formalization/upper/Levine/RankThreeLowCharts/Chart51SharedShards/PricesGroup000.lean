import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 3924 3930 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3924 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 3930 3936 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3930 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 3924 3936 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 3936 3942 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3936 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 3942 3948 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3942 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 3936 3948 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 3948 3954 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3948 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 3954 3960 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3954 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 3948 3960 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart51
