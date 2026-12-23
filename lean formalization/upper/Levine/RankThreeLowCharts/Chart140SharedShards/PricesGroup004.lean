import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 12164 12170 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12164 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 12170 12176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12170 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 12164 12176 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 12176 12182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12176 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 12182 12188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12182 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 12176 12188 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 12188 12194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12188 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 12194 12200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 12194 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 12188 12200 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart140
