import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 9592 9598 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9592 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 9598 9604 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9598 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 9592 9604 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 9604 9610 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9604 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 9610 9616 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9610 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 9604 9616 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 9616 9622 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9616 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 9622 9628 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9622 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 9616 9628 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart88
