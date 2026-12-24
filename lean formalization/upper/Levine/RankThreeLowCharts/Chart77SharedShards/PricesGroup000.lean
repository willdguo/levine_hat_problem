import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 7182 7188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7182 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 7188 7194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7188 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 7182 7194 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 7194 7200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7194 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 7200 7206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7200 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 7194 7206 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 7206 7212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7206 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 7212 7218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7212 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 7206 7218 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart77
