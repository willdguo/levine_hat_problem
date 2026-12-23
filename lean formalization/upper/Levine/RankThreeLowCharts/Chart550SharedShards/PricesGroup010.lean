import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile30_0 : Holds RankThreeCachedPrices.test 32831 32837 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32831 6 (by kernel_check_true)

private theorem tile30_1 : Holds RankThreeCachedPrices.test 32837 32843 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32837 6 (by kernel_check_true)

theorem pricesRange30 : Holds RankThreeCachedPrices.test 32831 32843 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds RankThreeCachedPrices.test 32843 32849 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32843 6 (by kernel_check_true)

private theorem tile31_1 : Holds RankThreeCachedPrices.test 32849 32855 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32849 6 (by kernel_check_true)

theorem pricesRange31 : Holds RankThreeCachedPrices.test 32843 32855 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

private theorem tile32_0 : Holds RankThreeCachedPrices.test 32855 32860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32855 5 (by kernel_check_true)

theorem pricesRange32 : Holds RankThreeCachedPrices.test 32855 32860 :=
  tile32_0

end Levine.RankThreeLowCharts.Chart550
