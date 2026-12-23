import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 11711 11717 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11711 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 11717 11723 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11717 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 11711 11723 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 11723 11729 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11723 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 11729 11735 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11729 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 11723 11735 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 11735 11741 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11735 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 11741 11747 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11741 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 11735 11747 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart136
