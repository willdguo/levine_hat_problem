import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds RankThreeCachedPrices.test 9890 9896 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9890 6 (by kernel_check_true)

private theorem tile0_1 : Holds RankThreeCachedPrices.test 9896 9902 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9896 6 (by kernel_check_true)

theorem pricesRange0 : Holds RankThreeCachedPrices.test 9890 9902 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds RankThreeCachedPrices.test 9902 9908 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9902 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 9908 9914 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9908 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 9902 9914 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds RankThreeCachedPrices.test 9914 9920 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9914 6 (by kernel_check_true)

private theorem tile2_1 : Holds RankThreeCachedPrices.test 9920 9926 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 9920 6 (by kernel_check_true)

theorem pricesRange2 : Holds RankThreeCachedPrices.test 9914 9926 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart90
