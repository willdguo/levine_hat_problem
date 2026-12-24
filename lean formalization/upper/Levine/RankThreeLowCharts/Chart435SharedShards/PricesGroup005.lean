import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 24761 24767 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24761 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 24767 24773 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24767 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 24761 24773 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 24773 24779 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24773 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 24779 24785 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24779 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 24773 24785 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 24785 24791 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24785 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 24791 24797 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24791 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 24785 24797 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart435
