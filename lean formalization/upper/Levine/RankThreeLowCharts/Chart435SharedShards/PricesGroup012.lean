import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds RankThreeCachedPrices.test 25013 25019 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25013 6 (by kernel_check_true)

private theorem tile36_1 : Holds RankThreeCachedPrices.test 25019 25025 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25019 6 (by kernel_check_true)

theorem pricesRange36 : Holds RankThreeCachedPrices.test 25013 25025 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds RankThreeCachedPrices.test 25025 25031 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25025 6 (by kernel_check_true)

private theorem tile37_1 : Holds RankThreeCachedPrices.test 25031 25037 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25031 6 (by kernel_check_true)

theorem pricesRange37 : Holds RankThreeCachedPrices.test 25025 25037 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds RankThreeCachedPrices.test 25037 25041 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25037 4 (by kernel_check_true)

theorem pricesRange38 : Holds RankThreeCachedPrices.test 25037 25041 :=
  tile38_0

end Levine.RankThreeLowCharts.Chart435
