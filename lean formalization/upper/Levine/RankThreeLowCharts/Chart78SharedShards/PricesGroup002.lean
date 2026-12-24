import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 7830 7836 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7830 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 7836 7842 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7836 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 7830 7842 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 7842 7848 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7842 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 7848 7854 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7848 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 7842 7854 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 7854 7860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7854 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 7860 7866 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7860 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 7854 7866 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart78
