import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile72_0 : Holds RankThreeCachedPrices.test 15034 15040 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15034 6 (by kernel_check_true)

private theorem tile72_1 : Holds RankThreeCachedPrices.test 15040 15046 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15040 6 (by kernel_check_true)

theorem pricesRange72 : Holds RankThreeCachedPrices.test 15034 15046 :=
  (SpaceCensus.CensusTable.join tile72_0 tile72_1)

private theorem tile73_0 : Holds RankThreeCachedPrices.test 15046 15052 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15046 6 (by kernel_check_true)

private theorem tile73_1 : Holds RankThreeCachedPrices.test 15052 15058 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15052 6 (by kernel_check_true)

theorem pricesRange73 : Holds RankThreeCachedPrices.test 15046 15058 :=
  (SpaceCensus.CensusTable.join tile73_0 tile73_1)

private theorem tile74_0 : Holds RankThreeCachedPrices.test 15058 15064 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15058 6 (by kernel_check_true)

private theorem tile74_1 : Holds RankThreeCachedPrices.test 15064 15070 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15064 6 (by kernel_check_true)

theorem pricesRange74 : Holds RankThreeCachedPrices.test 15058 15070 :=
  (SpaceCensus.CensusTable.join tile74_0 tile74_1)

end Levine.RankThreeLowCharts.Chart182
