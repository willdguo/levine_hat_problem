import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart114
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 10937 10943 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10937 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 10943 10949 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10943 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 10937 10949 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 10949 10955 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10949 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 10955 10961 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10955 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 10949 10961 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 10961 10967 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10961 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 10967 10973 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10967 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 10961 10973 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart114
