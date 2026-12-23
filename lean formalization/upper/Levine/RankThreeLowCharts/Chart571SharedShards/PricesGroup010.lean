import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 34097 34103 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34097 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 34103 34109 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34103 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 34097 34109 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 34109 34115 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34109 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 34115 34121 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34115 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 34109 34121 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 34121 34126 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 34121 5 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 34121 34126 :=
  tile32_0

end Levine.RankThreeLowCharts.Chart571
