import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 12200 12206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12200 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 12206 12212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12206 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 12200 12212 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 12212 12218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12212 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 12218 12224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12218 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 12212 12224 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 12224 12230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12224 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 12230 12236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12230 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 12224 12236 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart140
