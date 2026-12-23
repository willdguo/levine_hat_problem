import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart114
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 11009 11015 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11009 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 11015 11021 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11015 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 11009 11021 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 11021 11027 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11021 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 11027 11033 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11027 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 11021 11033 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 11033 11039 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11033 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 11039 11045 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 11039 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 11033 11045 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart114
