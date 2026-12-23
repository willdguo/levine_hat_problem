import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 4176 4182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4176 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 4182 4188 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4182 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 4176 4188 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 4188 4194 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4188 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 4194 4200 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4194 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 4188 4200 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 4200 4206 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4200 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 4206 4212 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4206 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 4200 4212 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart51
