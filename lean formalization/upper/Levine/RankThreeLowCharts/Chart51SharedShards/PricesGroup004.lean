import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 4068 4074 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4068 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 4074 4080 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4074 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 4068 4080 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 4080 4086 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4080 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 4086 4092 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4086 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 4080 4092 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 4092 4098 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4092 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 4098 4104 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4098 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 4092 4104 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart51
