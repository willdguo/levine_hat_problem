import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 22195 22201 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22195 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 22201 22207 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22201 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 22195 22207 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 22207 22213 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22207 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 22213 22219 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22213 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 22207 22219 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 22219 22225 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22219 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 22225 22231 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22225 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 22219 22231 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart371
