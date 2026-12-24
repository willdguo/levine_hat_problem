import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 8847 8853 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8847 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 8853 8859 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8853 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 8847 8859 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 8859 8865 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8859 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 8865 8871 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8865 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 8859 8871 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 8871 8877 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8871 6 (by kernel_check_true)

private theorem tile32_1 : Holds RankThreeCachedPrices.test 8877 8883 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 8877 6 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 8871 8883 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart83
