import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 4478 4484 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4478 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 4484 4490 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4484 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 4478 4490 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 4490 4496 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4490 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 4496 4502 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4496 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 4490 4502 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 4502 4508 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4502 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 4508 4514 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4508 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 4502 4514 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart53
