import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 21979 21985 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21979 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 21985 21991 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21985 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 21979 21991 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 21991 21997 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21991 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 21997 22003 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 21997 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 21991 22003 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 22003 22009 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22003 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 22009 22015 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22009 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 22003 22015 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart371
