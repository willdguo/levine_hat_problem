import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 39937 39943 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39937 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 39943 39949 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39943 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 39937 39949 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 39949 39955 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39949 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 39955 39961 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39955 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 39949 39961 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 39961 39967 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39961 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 39967 39973 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39967 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 39961 39973 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart747
