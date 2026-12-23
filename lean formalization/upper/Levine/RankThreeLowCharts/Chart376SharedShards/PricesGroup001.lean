import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 22729 22735 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22729 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 22735 22741 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22735 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 22729 22741 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 22741 22747 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22741 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 22747 22753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22747 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 22741 22753 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 22753 22759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22753 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 22759 22765 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22759 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 22753 22765 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart376
