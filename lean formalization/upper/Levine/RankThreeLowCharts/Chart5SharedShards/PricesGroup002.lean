import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 888 894 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 888 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 894 900 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 894 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 888 900 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 900 906 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 900 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 906 912 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 906 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 900 912 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 912 918 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 912 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 918 924 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 918 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 912 924 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart5
