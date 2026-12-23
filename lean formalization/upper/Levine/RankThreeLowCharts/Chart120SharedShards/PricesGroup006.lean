import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 11416 11422 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11416 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 11422 11428 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11422 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 11416 11428 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 11428 11434 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11428 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 11434 11440 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11434 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 11428 11440 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 11440 11446 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11440 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 11446 11452 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11446 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 11440 11452 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart120
