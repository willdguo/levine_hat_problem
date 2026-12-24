import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 1032 1038 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1032 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 1038 1044 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1038 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 1032 1044 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 1044 1050 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1044 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 1050 1056 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1050 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 1044 1056 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 1056 1062 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1056 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 1062 1068 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1062 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 1056 1068 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart5
