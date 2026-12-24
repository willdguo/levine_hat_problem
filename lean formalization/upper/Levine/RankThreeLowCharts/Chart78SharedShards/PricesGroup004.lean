import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 7902 7908 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7902 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 7908 7914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7908 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 7902 7914 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 7914 7920 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7914 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 7920 7926 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7920 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 7914 7926 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 7926 7932 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7926 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 7932 7938 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7932 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 7926 7938 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart78
