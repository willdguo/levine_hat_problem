import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 32651 32657 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32651 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 32657 32663 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32657 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 32651 32663 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 32663 32669 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32663 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 32669 32675 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32669 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 32663 32675 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 32675 32681 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32675 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 32681 32687 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32681 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 32675 32687 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart550
