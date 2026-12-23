import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 5944 5950 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5944 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 5950 5956 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5950 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 5944 5956 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 5956 5962 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5956 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 5962 5968 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5962 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 5956 5968 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 5968 5974 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5968 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 5974 5980 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5974 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 5968 5980 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart57
