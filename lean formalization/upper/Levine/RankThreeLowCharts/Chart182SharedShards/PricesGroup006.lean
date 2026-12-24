import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 14386 14392 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14386 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 14392 14398 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14392 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 14386 14398 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 14398 14404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14398 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 14404 14410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14404 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 14398 14410 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 14410 14416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14410 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 14416 14422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14416 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 14410 14422 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart182
