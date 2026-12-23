import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 8957 8963 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8957 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 8963 8969 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8963 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 8957 8969 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 8969 8975 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8969 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 8975 8981 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8975 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 8969 8981 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 8981 8987 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8981 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 8987 8993 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8987 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 8981 8993 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart84
