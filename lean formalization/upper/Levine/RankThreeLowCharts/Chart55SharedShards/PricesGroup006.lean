import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 5146 5152 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5146 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 5152 5158 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5152 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 5146 5158 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 5158 5164 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5158 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 5164 5170 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5164 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 5158 5170 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 5170 5176 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5170 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 5176 5182 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5176 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 5170 5182 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart55
