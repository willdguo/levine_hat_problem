import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 38344 38350 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38344 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 38350 38356 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38350 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 38344 38356 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 38356 38362 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38356 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 38362 38368 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38362 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 38356 38368 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 38368 38374 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38368 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 38374 38380 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38374 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 38368 38380 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart720
