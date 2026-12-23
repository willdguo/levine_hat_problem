import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 9173 9179 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9173 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 9179 9185 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9179 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 9173 9185 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 9185 9191 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9185 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 9191 9197 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9191 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 9185 9197 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 9197 9203 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9197 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 9203 9209 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9203 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 9197 9209 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart84
