import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 2534 2540 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2534 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 2540 2546 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2540 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 2534 2546 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 2546 2552 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2546 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 2552 2558 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2552 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 2546 2558 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 2558 2560 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 2558 2 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 2558 2560 :=
  tile23_0

end Levine.RankThreeLowCharts.Chart23
