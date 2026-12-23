import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 31389 31395 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31389 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 31395 31401 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31395 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 31389 31401 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 31401 31407 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31401 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 31407 31413 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31407 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 31401 31413 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 31413 31419 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31413 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 31419 31425 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31419 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 31413 31425 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart520
