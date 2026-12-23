import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 39075 39081 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39075 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 39081 39087 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39081 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 39075 39087 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 39087 39093 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39087 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 39093 39099 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39093 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 39087 39099 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 39099 39105 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39099 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 39105 39111 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 39105 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 39099 39111 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart735
