import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 10142 10148 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10142 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 10148 10154 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10148 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 10142 10154 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 10154 10160 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10154 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 10160 10162 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10160 2 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 10154 10162 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

end Levine.RankThreeLowCharts.Chart90
