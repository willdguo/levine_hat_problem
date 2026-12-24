import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 5002 5008 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5002 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 5008 5014 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5008 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 5002 5014 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 5014 5020 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5014 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 5020 5026 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5020 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 5014 5026 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 5026 5032 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5026 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 5032 5038 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 5032 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 5026 5038 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart55
