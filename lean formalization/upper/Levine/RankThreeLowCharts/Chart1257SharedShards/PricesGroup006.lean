import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart1257
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 47732 47738 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47732 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 47738 47744 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47738 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 47732 47744 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 47744 47750 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47744 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 47750 47756 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47750 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 47744 47756 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 47756 47762 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47756 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 47762 47768 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 47762 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 47756 47768 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart1257
