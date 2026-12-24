import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 8739 8745 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8739 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 8745 8751 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8745 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 8739 8751 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 8751 8757 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8751 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 8757 8763 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8757 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 8751 8763 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 8763 8769 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8763 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 8769 8775 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8769 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 8763 8775 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart83
