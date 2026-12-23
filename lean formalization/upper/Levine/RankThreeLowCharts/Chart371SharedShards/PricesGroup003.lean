import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 22087 22093 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22087 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 22093 22099 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22093 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 22087 22099 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 22099 22105 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22099 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 22105 22111 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22105 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 22099 22111 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 22111 22117 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22111 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 22117 22123 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 22117 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 22111 22123 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart371
