import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart550
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 32579 32585 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32579 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 32585 32591 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32585 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 32579 32591 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 32591 32597 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32591 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 32597 32603 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32597 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 32591 32603 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 32603 32609 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32603 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 32609 32615 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 32609 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 32603 32615 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart550
