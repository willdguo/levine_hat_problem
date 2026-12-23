import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 38013 38019 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38013 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 38019 38025 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38019 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 38013 38025 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 38025 38031 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38025 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 38031 38037 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38031 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 38025 38037 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 38037 38043 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38037 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 38043 38049 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38043 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 38037 38049 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart706
