import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 32059 32065 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32059 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 32065 32071 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32065 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 32059 32071 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 32071 32077 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32071 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 32077 32083 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32077 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 32071 32083 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 32083 32089 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32083 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 32089 32095 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32089 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 32083 32095 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart524
