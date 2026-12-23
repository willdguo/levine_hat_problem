import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 13712 13718 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13712 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 13718 13724 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13718 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 13712 13724 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 13724 13730 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13724 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 13730 13736 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13730 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 13724 13736 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 13736 13742 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13736 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 13742 13748 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 13742 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 13736 13748 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart174
