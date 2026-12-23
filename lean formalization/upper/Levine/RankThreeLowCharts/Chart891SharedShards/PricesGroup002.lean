import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 42790 42796 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42790 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 42796 42802 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42796 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 42790 42802 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 42802 42808 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42802 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 42808 42814 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42808 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 42802 42814 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 42814 42820 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42814 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 42820 42826 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42820 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 42814 42826 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart891
