import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 8631 8637 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8631 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 8637 8643 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8637 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 8631 8643 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 8643 8649 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8643 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 8649 8655 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8649 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 8643 8655 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 8655 8661 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8655 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 8661 8667 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8661 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 8655 8667 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart83
