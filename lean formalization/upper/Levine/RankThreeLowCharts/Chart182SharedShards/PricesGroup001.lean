import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 14206 14212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14206 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 14212 14218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14212 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 14206 14218 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 14218 14224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14218 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 14224 14230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14224 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 14218 14230 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 14230 14236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14230 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 14236 14242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14236 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 14230 14242 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart182
