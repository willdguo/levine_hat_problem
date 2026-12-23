import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 32615 32621 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32615 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 32621 32627 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32621 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 32615 32627 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 32627 32633 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32627 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 32633 32639 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32633 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 32627 32639 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 32639 32645 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32639 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 32645 32651 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32645 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 32639 32651 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart550
