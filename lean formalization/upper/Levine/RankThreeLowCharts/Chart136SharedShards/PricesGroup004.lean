import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 11675 11681 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11675 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 11681 11687 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11681 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 11675 11687 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 11687 11693 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11687 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 11693 11699 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11693 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 11687 11699 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 11699 11705 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11699 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 11705 11711 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11705 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 11699 11711 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart136
