import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds RankThreeCachedPrices.test 42898 42904 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42898 6 (by kernel_check_true)

private theorem tile15_1 : Holds RankThreeCachedPrices.test 42904 42910 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42904 6 (by kernel_check_true)

theorem pricesRange15 : Holds RankThreeCachedPrices.test 42898 42910 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

private theorem tile16_0 : Holds RankThreeCachedPrices.test 42910 42916 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42910 6 (by kernel_check_true)

private theorem tile16_1 : Holds RankThreeCachedPrices.test 42916 42922 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42916 6 (by kernel_check_true)

theorem pricesRange16 : Holds RankThreeCachedPrices.test 42910 42922 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds RankThreeCachedPrices.test 42922 42928 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42922 6 (by kernel_check_true)

private theorem tile17_1 : Holds RankThreeCachedPrices.test 42928 42934 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 42928 6 (by kernel_check_true)

theorem pricesRange17 : Holds RankThreeCachedPrices.test 42922 42934 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

end Levine.RankThreeLowCharts.Chart891
