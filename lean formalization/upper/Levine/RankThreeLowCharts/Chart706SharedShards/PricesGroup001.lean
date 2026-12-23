import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 37797 37803 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37797 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 37803 37809 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37803 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 37797 37809 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 37809 37815 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37809 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 37815 37821 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37815 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 37809 37821 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 37821 37827 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37821 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 37827 37833 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 37827 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 37821 37833 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart706
