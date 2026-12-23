import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 32723 32729 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32723 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 32729 32735 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32729 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 32723 32735 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 32735 32741 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32735 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 32741 32747 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32741 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 32735 32747 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 32747 32753 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32747 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 32753 32759 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32753 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 32747 32759 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart550
