import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 24725 24731 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24725 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 24731 24737 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24731 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 24725 24737 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 24737 24743 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24737 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 24743 24749 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24743 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 24737 24749 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 24749 24755 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24749 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 24755 24761 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24755 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 24749 24761 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart435
