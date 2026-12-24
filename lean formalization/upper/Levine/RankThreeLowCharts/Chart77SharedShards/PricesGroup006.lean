import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 7398 7404 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7398 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 7404 7410 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7404 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 7398 7410 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 7410 7416 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7410 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 7416 7422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7416 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 7410 7422 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 7422 7428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7422 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 7428 7434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7428 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 7422 7434 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart77
