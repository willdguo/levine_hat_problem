import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 1852 1858 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1852 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 1858 1860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 1858 2 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 1852 1860 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

end Levine.RankThreeLowCharts.Chart9
