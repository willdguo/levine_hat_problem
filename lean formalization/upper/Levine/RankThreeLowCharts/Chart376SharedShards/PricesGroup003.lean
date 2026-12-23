import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 22801 22807 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22801 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 22807 22813 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22807 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 22801 22813 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 22813 22819 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22813 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 22819 22825 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22819 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 22813 22825 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 22825 22831 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22825 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 22831 22837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22831 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 22825 22837 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart376
