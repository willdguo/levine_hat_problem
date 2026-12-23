import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds RankThreeCachedPrices.test 20749 20755 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20749 6 (by kernel_check_true)

private theorem tile12_1 : Holds RankThreeCachedPrices.test 20755 20761 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20755 6 (by kernel_check_true)

theorem pricesRange12 : Holds RankThreeCachedPrices.test 20749 20761 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds RankThreeCachedPrices.test 20761 20767 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20761 6 (by kernel_check_true)

private theorem tile13_1 : Holds RankThreeCachedPrices.test 20767 20773 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20767 6 (by kernel_check_true)

theorem pricesRange13 : Holds RankThreeCachedPrices.test 20761 20773 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds RankThreeCachedPrices.test 20773 20779 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20773 6 (by kernel_check_true)

private theorem tile14_1 : Holds RankThreeCachedPrices.test 20779 20785 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 20779 6 (by kernel_check_true)

theorem pricesRange14 : Holds RankThreeCachedPrices.test 20773 20785 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart313
