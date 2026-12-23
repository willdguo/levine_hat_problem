import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 11747 11753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11747 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 11753 11759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11753 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 11747 11759 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 11759 11765 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11759 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 11765 11771 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11765 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 11759 11771 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 11771 11777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11771 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 11777 11783 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11777 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 11771 11783 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart136
