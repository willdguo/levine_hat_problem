import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart0
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 36 42 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 36 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 42 48 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 36 48 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 48 54 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 48 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 54 60 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 54 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 48 60 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 60 66 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 60 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 66 72 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 66 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 60 72 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart0
