import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 630 636 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 630 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 636 642 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 636 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 630 642 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 642 648 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 642 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 648 654 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 648 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 642 654 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 654 660 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 654 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 660 666 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 660 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 654 666 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart4
