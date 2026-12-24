import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 7218 7224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7218 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 7224 7230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7224 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 7218 7230 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 7230 7236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7230 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 7236 7242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7236 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 7230 7242 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 7242 7248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7242 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 7248 7254 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7248 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 7242 7254 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart77
