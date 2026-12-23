import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile33_0 : Holds RankThreeCachedPrices.test 23089 23095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23089 6 (by kernel_check_true)

private theorem tile33_1 : Holds RankThreeCachedPrices.test 23095 23101 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23095 6 (by kernel_check_true)

theorem pricesRange33 : Holds RankThreeCachedPrices.test 23089 23101 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds RankThreeCachedPrices.test 23101 23107 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23101 6 (by kernel_check_true)

private theorem tile34_1 : Holds RankThreeCachedPrices.test 23107 23113 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23107 6 (by kernel_check_true)

theorem pricesRange34 : Holds RankThreeCachedPrices.test 23101 23113 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds RankThreeCachedPrices.test 23113 23119 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23113 6 (by kernel_check_true)

private theorem tile35_1 : Holds RankThreeCachedPrices.test 23119 23125 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 23119 6 (by kernel_check_true)

theorem pricesRange35 : Holds RankThreeCachedPrices.test 23113 23125 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart376
