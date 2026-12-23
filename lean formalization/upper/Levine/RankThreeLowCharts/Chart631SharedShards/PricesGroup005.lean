import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 35810 35816 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35810 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 35816 35822 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35816 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 35810 35822 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 35822 35828 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35822 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 35828 35834 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35828 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 35822 35834 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 35834 35840 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35834 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 35840 35846 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 35840 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 35834 35846 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart631
