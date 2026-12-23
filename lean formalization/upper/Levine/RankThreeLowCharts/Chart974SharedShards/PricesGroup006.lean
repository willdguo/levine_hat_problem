import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 44185 44191 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44185 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 44191 44197 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44191 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 44185 44197 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 44197 44203 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44197 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 44203 44209 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44203 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 44197 44209 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 44209 44215 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44209 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 44215 44221 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 44215 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 44209 44221 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart974
