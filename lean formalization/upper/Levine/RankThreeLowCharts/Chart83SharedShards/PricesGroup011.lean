import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 8883 8889 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8883 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 8889 8895 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8889 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 8883 8895 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 8895 8901 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8895 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 8901 8907 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8901 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 8895 8907 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 8907 8913 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8907 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 8913 8919 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8913 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 8907 8919 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart83
