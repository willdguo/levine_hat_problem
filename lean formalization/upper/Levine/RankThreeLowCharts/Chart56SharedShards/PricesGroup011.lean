import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 5698 5704 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5698 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 5704 5710 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5704 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 5698 5710 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 5710 5716 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5710 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 5716 5722 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5716 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 5710 5722 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 5722 5728 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5722 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 5722 5728 :=
  tile35_0

end Levine.RankThreeLowCharts.Chart56
