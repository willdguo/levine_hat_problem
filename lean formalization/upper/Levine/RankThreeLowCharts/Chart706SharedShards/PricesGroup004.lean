import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 37905 37911 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37905 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 37911 37917 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37911 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 37905 37917 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 37917 37923 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37917 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 37923 37929 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37923 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 37917 37929 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 37929 37935 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37929 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 37935 37941 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37935 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 37929 37941 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart706
