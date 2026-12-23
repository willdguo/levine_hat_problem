import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 6976 6982 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6976 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 6982 6988 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6982 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 6976 6988 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 6988 6994 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6988 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 6994 7000 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6994 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 6988 7000 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 7000 7006 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7000 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 7006 7012 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7006 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 7000 7012 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart75
