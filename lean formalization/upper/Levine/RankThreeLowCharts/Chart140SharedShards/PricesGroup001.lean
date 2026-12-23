import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 12056 12062 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12056 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 12062 12068 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12062 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 12056 12068 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 12068 12074 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12068 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 12074 12080 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12074 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 12068 12080 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 12080 12086 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12080 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 12086 12092 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12086 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 12080 12092 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart140
