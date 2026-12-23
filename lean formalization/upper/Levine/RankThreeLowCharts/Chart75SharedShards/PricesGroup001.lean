import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 6868 6874 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6868 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 6874 6880 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6874 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 6868 6880 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 6880 6886 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6880 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 6886 6892 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6886 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 6880 6892 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 6892 6898 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6892 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 6898 6904 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 6898 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 6892 6904 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart75
