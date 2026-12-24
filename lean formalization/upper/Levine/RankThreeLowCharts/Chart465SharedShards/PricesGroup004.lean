import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 27885 27891 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27885 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 27891 27897 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27891 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 27885 27897 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 27897 27903 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27897 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 27903 27909 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27903 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 27897 27909 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 27909 27915 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27909 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 27915 27921 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27915 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 27909 27921 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart465
