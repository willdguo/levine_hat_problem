import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 10106 10112 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10106 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 10112 10118 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10112 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 10106 10118 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 10118 10124 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10118 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 10124 10130 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10124 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 10118 10130 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 10130 10136 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10130 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 10136 10142 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10136 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 10130 10142 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart90
