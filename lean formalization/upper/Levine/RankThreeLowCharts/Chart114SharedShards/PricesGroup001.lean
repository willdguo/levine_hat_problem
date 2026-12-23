import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart114
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds RankThreeCachedPrices.test 10973 10979 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10973 6 (by kernel_check_true)

private theorem tile3_1 : Holds RankThreeCachedPrices.test 10979 10985 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10979 6 (by kernel_check_true)

theorem pricesRange3 : Holds RankThreeCachedPrices.test 10973 10985 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

private theorem tile4_0 : Holds RankThreeCachedPrices.test 10985 10991 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10985 6 (by kernel_check_true)

private theorem tile4_1 : Holds RankThreeCachedPrices.test 10991 10997 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10991 6 (by kernel_check_true)

theorem pricesRange4 : Holds RankThreeCachedPrices.test 10985 10997 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds RankThreeCachedPrices.test 10997 11003 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 10997 6 (by kernel_check_true)

private theorem tile5_1 : Holds RankThreeCachedPrices.test 11003 11009 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11003 6 (by kernel_check_true)

theorem pricesRange5 : Holds RankThreeCachedPrices.test 10997 11009 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart114
