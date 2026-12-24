import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 24977 24983 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24977 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 24983 24989 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24983 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 24977 24989 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 24989 24995 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24989 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 24995 25001 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24995 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 24989 25001 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 25001 25007 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25001 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 25007 25013 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25007 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 25001 25013 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart435
