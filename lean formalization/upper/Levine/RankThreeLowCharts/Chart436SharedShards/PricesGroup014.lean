import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile42_0 : Holds RankThreeCachedPrices.test 25545 25551 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25545 6 (by kernel_check_true)

private theorem tile42_1 : Holds RankThreeCachedPrices.test 25551 25557 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25551 6 (by kernel_check_true)

theorem pricesRange42 : Holds RankThreeCachedPrices.test 25545 25557 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds RankThreeCachedPrices.test 25557 25563 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25557 6 (by kernel_check_true)

private theorem tile43_1 : Holds RankThreeCachedPrices.test 25563 25569 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25563 6 (by kernel_check_true)

theorem pricesRange43 : Holds RankThreeCachedPrices.test 25557 25569 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

private theorem tile44_0 : Holds RankThreeCachedPrices.test 25569 25575 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25569 6 (by kernel_check_true)

private theorem tile44_1 : Holds RankThreeCachedPrices.test 25575 25581 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25575 6 (by kernel_check_true)

theorem pricesRange44 : Holds RankThreeCachedPrices.test 25569 25581 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

end Levine.RankThreeLowCharts.Chart436
