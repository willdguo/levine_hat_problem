import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 3960 3966 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3960 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 3966 3972 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3966 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 3960 3972 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 3972 3978 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3972 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 3978 3984 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3978 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 3972 3984 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 3984 3990 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3984 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 3990 3996 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 3990 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 3984 3996 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart51
