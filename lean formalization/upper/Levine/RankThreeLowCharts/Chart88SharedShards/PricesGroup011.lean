import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 9736 9742 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9736 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 9742 9748 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9742 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 9736 9748 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 9748 9754 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9748 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 9754 9760 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9754 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 9748 9760 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 9760 9766 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9760 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 9766 9772 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9766 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 9760 9772 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart88
