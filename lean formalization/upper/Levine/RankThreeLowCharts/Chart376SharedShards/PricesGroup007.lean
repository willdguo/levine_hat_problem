import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 22945 22951 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22945 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 22951 22957 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22951 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 22945 22957 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 22957 22963 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22957 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 22963 22969 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22963 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 22957 22969 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 22969 22975 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22969 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 22975 22981 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22975 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 22969 22981 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart376
