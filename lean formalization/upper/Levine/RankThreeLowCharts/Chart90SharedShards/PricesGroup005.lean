import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 10070 10076 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10070 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 10076 10082 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10076 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 10070 10082 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 10082 10088 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10082 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 10088 10094 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10088 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 10082 10094 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 10094 10100 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10094 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 10100 10106 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10100 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 10094 10106 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart90
