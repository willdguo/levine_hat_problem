import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 31951 31957 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31951 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 31957 31963 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31957 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 31951 31963 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 31963 31969 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31963 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 31969 31975 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31969 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 31963 31975 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 31975 31981 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31975 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 31981 31987 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31981 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 31975 31987 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart524
