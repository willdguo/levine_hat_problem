import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile18_0 : Holds RankThreeCachedPrices.test 25257 25263 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25257 6 (by kernel_check_true)

private theorem tile18_1 : Holds RankThreeCachedPrices.test 25263 25269 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25263 6 (by kernel_check_true)

theorem pricesRange18 : Holds RankThreeCachedPrices.test 25257 25269 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds RankThreeCachedPrices.test 25269 25275 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25269 6 (by kernel_check_true)

private theorem tile19_1 : Holds RankThreeCachedPrices.test 25275 25281 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25275 6 (by kernel_check_true)

theorem pricesRange19 : Holds RankThreeCachedPrices.test 25269 25281 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

private theorem tile20_0 : Holds RankThreeCachedPrices.test 25281 25287 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25281 6 (by kernel_check_true)

private theorem tile20_1 : Holds RankThreeCachedPrices.test 25287 25293 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25287 6 (by kernel_check_true)

theorem pricesRange20 : Holds RankThreeCachedPrices.test 25281 25293 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

end Levine.RankThreeLowCharts.Chart436
