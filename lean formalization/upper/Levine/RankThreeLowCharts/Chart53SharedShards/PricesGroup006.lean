import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 4514 4520 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4514 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 4520 4526 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4520 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 4514 4526 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 4526 4532 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4526 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 4532 4538 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4532 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 4526 4538 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 4538 4544 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4538 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 4544 4549 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4544 5 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 4538 4549 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart53
