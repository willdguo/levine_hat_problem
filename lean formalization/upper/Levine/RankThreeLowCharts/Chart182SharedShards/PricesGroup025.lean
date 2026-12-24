import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile75_0 : Holds RankThreeCachedPrices.test 15070 15076 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15070 6 (by kernel_check_true)

private theorem tile75_1 : Holds RankThreeCachedPrices.test 15076 15082 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15076 6 (by kernel_check_true)

theorem pricesRange75 : Holds RankThreeCachedPrices.test 15070 15082 :=
  (SpaceCensus.CensusTable.join tile75_0 tile75_1)

private theorem tile76_0 : Holds RankThreeCachedPrices.test 15082 15088 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15082 6 (by kernel_check_true)

private theorem tile76_1 : Holds RankThreeCachedPrices.test 15088 15094 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15088 6 (by kernel_check_true)

theorem pricesRange76 : Holds RankThreeCachedPrices.test 15082 15094 :=
  (SpaceCensus.CensusTable.join tile76_0 tile76_1)

private theorem tile77_0 : Holds RankThreeCachedPrices.test 15094 15100 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15094 6 (by kernel_check_true)

private theorem tile77_1 : Holds RankThreeCachedPrices.test 15100 15106 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 15100 6 (by kernel_check_true)

theorem pricesRange77 : Holds RankThreeCachedPrices.test 15094 15106 :=
  (SpaceCensus.CensusTable.join tile77_0 tile77_1)

end Levine.RankThreeLowCharts.Chart182
