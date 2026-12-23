import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 33989 33995 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33989 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 33995 34001 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 33995 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 33989 34001 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 34001 34007 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34001 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 34007 34013 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34007 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 34001 34013 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 34013 34019 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34013 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 34019 34025 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34019 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 34013 34025 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart571
