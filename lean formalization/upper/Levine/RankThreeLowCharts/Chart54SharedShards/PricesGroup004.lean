import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 4693 4699 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4693 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 4699 4705 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4699 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 4693 4705 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 4705 4711 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4705 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 4711 4717 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4711 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 4705 4717 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 4717 4723 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4717 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 4723 4729 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4723 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 4717 4729 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart54
