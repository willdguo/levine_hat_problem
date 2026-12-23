import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 38668 38674 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38668 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 38674 38680 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38674 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 38668 38680 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 38680 38686 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38680 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 38686 38690 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 38686 4 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 38680 38690 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

end Levine.RankThreeLowCharts.Chart720
