import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 8010 8016 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8010 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 8016 8022 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8016 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 8010 8022 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 8022 8028 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8022 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 8028 8034 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8028 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 8022 8034 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 8034 8040 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8034 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 8040 8046 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8040 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 8034 8046 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart78
