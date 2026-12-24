import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 9484 9490 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9484 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 9490 9496 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9490 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 9484 9496 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 9496 9502 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9496 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 9502 9508 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9502 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 9496 9508 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 9508 9514 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9508 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 9514 9520 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9514 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 9508 9520 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart88
