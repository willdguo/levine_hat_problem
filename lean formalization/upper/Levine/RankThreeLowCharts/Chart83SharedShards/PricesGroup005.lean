import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 8667 8673 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8667 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 8673 8679 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8673 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 8667 8679 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 8679 8685 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8679 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 8685 8691 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8685 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 8679 8691 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 8691 8697 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8691 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 8697 8703 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8697 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 8691 8703 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart83
