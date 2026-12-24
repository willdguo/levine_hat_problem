import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile42_0 : Holds RankThreeCachedPrices.test 26212 26218 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26212 6 (by kernel_check_true)

private theorem tile42_1 : Holds RankThreeCachedPrices.test 26218 26224 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26218 6 (by kernel_check_true)

theorem pricesRange42 : Holds RankThreeCachedPrices.test 26212 26224 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds RankThreeCachedPrices.test 26224 26230 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26224 6 (by kernel_check_true)

private theorem tile43_1 : Holds RankThreeCachedPrices.test 26230 26236 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26230 6 (by kernel_check_true)

theorem pricesRange43 : Holds RankThreeCachedPrices.test 26224 26236 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

private theorem tile44_0 : Holds RankThreeCachedPrices.test 26236 26242 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26236 6 (by kernel_check_true)

private theorem tile44_1 : Holds RankThreeCachedPrices.test 26242 26248 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 26242 6 (by kernel_check_true)

theorem pricesRange44 : Holds RankThreeCachedPrices.test 26236 26248 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

end Levine.RankThreeLowCharts.Chart437
