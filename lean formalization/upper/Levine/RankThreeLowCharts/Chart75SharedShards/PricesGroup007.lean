import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart75
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 7084 7090 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7084 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 7090 7096 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7090 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 7084 7096 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 7096 7102 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7096 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 7102 7108 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7102 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 7096 7108 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 7108 7114 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7108 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 7114 7120 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7114 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 7108 7120 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart75
