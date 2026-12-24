import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds RankThreeCachedPrices.test 24653 24659 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24653 6 (by kernel_check_true)

private theorem tile6_1 : Holds RankThreeCachedPrices.test 24659 24665 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24659 6 (by kernel_check_true)

theorem pricesRange6 : Holds RankThreeCachedPrices.test 24653 24665 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds RankThreeCachedPrices.test 24665 24671 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24665 6 (by kernel_check_true)

private theorem tile7_1 : Holds RankThreeCachedPrices.test 24671 24677 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24671 6 (by kernel_check_true)

theorem pricesRange7 : Holds RankThreeCachedPrices.test 24665 24677 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

private theorem tile8_0 : Holds RankThreeCachedPrices.test 24677 24683 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24677 6 (by kernel_check_true)

private theorem tile8_1 : Holds RankThreeCachedPrices.test 24683 24689 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 24683 6 (by kernel_check_true)

theorem pricesRange8 : Holds RankThreeCachedPrices.test 24677 24689 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart435
