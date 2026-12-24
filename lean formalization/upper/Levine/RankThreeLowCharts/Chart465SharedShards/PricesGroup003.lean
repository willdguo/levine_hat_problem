import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 27849 27855 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27849 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 27855 27861 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27855 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 27849 27861 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 27861 27867 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27861 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 27867 27873 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27867 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 27861 27873 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 27873 27879 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27873 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 27879 27885 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 27879 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 27873 27885 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart465
