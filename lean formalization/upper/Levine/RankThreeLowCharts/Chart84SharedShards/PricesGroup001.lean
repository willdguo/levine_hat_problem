import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 8993 8999 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8993 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 8999 9005 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8999 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 8993 9005 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 9005 9011 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9005 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 9011 9017 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9011 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 9005 9017 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 9017 9023 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9017 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 9023 9029 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9023 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 9017 9029 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart84
