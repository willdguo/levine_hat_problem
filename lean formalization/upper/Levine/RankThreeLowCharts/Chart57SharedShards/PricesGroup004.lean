import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 5872 5878 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5872 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 5878 5884 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5878 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 5872 5884 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 5884 5890 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5884 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 5890 5896 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5890 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 5884 5896 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 5896 5902 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5896 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 5902 5908 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5902 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 5896 5908 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart57
