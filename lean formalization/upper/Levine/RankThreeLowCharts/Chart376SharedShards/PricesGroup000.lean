import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 22693 22699 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22693 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 22699 22705 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22699 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 22693 22705 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 22705 22711 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22705 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 22711 22717 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22711 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 22705 22717 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 22717 22723 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22717 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 22723 22729 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22723 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 22717 22729 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart376
