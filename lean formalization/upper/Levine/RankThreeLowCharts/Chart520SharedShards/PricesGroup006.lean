import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 31461 31467 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31461 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 31467 31473 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31467 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 31461 31473 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 31473 31479 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31473 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 31479 31485 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31479 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 31473 31485 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 31485 31491 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31485 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 31491 31497 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31491 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 31485 31497 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart520
