import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 21292 21298 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21292 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 21298 21304 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21298 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 21292 21304 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 21304 21310 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21304 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 21310 21316 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21310 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 21304 21316 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 21316 21322 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21316 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 21322 21328 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21322 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 21316 21328 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart368
