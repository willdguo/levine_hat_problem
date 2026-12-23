import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 39973 39979 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39973 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 39979 39985 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39979 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 39973 39985 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 39985 39991 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39985 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 39991 39997 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39991 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 39985 39997 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 39997 40003 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39997 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 40003 40009 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 40003 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 39997 40009 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart747
