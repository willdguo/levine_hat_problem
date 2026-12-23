import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 43969 43975 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43969 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 43975 43981 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43975 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 43969 43981 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 43981 43987 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43981 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 43987 43993 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43987 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 43981 43993 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 43993 43999 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43993 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 43999 44005 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 43999 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 43993 44005 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart974
