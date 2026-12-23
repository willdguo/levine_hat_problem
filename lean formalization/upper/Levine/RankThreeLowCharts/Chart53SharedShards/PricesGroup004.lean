import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 4442 4448 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4442 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 4448 4454 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4448 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 4442 4454 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 4454 4460 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4454 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 4460 4466 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4460 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 4454 4466 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 4466 4472 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4466 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 4472 4478 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4472 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 4466 4478 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart53
