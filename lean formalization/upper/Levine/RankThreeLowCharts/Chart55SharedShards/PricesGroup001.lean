import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 4966 4972 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4966 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 4972 4978 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4972 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 4966 4978 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 4978 4984 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4978 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 4984 4990 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4984 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 4978 4990 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 4990 4996 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4990 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 4996 5002 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4996 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 4990 5002 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart55
