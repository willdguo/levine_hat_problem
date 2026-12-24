import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 4909 4915 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4909 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 4915 4921 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4915 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 4909 4921 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 4921 4927 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4921 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 4927 4930 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4927 3 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 4921 4930 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

end Levine.RankThreeLowCharts.Chart54
