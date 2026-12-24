import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 14170 14176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14170 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 14176 14182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14176 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 14170 14182 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 14182 14188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14182 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 14188 14194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14188 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 14182 14194 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 14194 14200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14194 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 14200 14206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14200 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 14194 14206 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart182
