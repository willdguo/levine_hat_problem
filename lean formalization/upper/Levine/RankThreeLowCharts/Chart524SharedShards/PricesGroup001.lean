import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart524
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 31987 31993 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31987 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 31993 31999 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31993 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 31987 31999 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 31999 32005 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 31999 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 32005 32011 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32005 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 31999 32011 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 32011 32017 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32011 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 32017 32023 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32017 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 32011 32023 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart524
