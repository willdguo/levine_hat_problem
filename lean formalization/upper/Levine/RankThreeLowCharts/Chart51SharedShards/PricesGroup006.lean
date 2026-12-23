import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 4140 4146 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4140 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 4146 4152 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4146 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 4140 4152 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 4152 4158 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4152 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 4158 4164 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4158 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 4152 4164 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 4164 4170 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4164 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 4170 4176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 4170 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 4164 4176 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart51
