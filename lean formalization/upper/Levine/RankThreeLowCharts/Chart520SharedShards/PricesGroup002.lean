import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 31317 31323 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31317 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 31323 31329 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31323 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 31317 31329 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 31329 31335 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31329 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 31335 31341 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31335 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 31329 31341 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 31341 31347 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31341 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 31347 31353 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31347 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 31341 31353 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart520
