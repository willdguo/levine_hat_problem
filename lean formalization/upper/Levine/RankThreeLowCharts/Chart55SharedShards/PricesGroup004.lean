import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 5074 5080 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5074 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 5080 5086 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5080 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 5074 5086 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 5086 5092 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5086 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 5092 5098 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5092 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 5086 5098 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 5098 5104 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5098 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 5104 5110 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5104 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 5098 5110 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart55
