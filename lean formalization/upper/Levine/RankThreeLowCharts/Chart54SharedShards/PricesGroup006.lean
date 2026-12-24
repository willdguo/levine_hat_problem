import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 4765 4771 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4765 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 4771 4777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4771 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 4765 4777 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 4777 4783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4777 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 4783 4789 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4783 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 4777 4789 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 4789 4795 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4789 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 4795 4801 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4795 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 4789 4801 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart54
