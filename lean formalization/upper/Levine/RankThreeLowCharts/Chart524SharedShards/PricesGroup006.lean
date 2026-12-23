import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 32167 32173 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32167 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 32173 32179 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32173 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 32167 32179 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 32179 32185 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32179 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 32185 32191 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32185 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 32179 32191 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 32191 32197 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32191 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 32197 32203 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32197 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 32191 32203 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart524
