import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 27741 27747 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27741 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 27747 27753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27747 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 27741 27753 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 27753 27759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27753 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 27759 27765 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27759 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 27753 27765 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 27765 27771 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27765 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 27771 27777 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27771 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 27765 27777 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart465
