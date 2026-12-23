import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 32687 32693 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32687 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 32693 32699 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32693 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 32687 32699 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 32699 32705 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32699 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 32705 32711 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32705 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 32699 32711 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 32711 32717 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32711 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 32717 32723 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32717 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 32711 32723 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart550
