import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile21_0 : Holds RankThreeCachedPrices.test 25293 25299 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25293 6 (by kernel_check_true)

private theorem tile21_1 : Holds RankThreeCachedPrices.test 25299 25305 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25299 6 (by kernel_check_true)

theorem pricesRange21 : Holds RankThreeCachedPrices.test 25293 25305 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds RankThreeCachedPrices.test 25305 25311 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25305 6 (by kernel_check_true)

private theorem tile22_1 : Holds RankThreeCachedPrices.test 25311 25317 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25311 6 (by kernel_check_true)

theorem pricesRange22 : Holds RankThreeCachedPrices.test 25305 25317 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds RankThreeCachedPrices.test 25317 25323 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25317 6 (by kernel_check_true)

private theorem tile23_1 : Holds RankThreeCachedPrices.test 25323 25329 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 25323 6 (by kernel_check_true)

theorem pricesRange23 : Holds RankThreeCachedPrices.test 25317 25329 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart436
