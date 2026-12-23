import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 31281 31287 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31281 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 31287 31293 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31287 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 31281 31293 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 31293 31299 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31293 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 31299 31305 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31299 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 31293 31305 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 31305 31311 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31305 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 31311 31317 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31311 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 31305 31317 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart520
