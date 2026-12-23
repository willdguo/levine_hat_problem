import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 42826 42832 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42826 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 42832 42838 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42832 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 42826 42838 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 42838 42844 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42838 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 42844 42850 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42844 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 42838 42850 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 42850 42856 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42850 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 42856 42862 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42856 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 42850 42862 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart891
