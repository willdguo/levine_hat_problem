import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds RankThreeCachedPrices.test 7866 7872 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7866 6 (by kernel_check_true)

private theorem tile9_1 : Holds RankThreeCachedPrices.test 7872 7878 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7872 6 (by kernel_check_true)

theorem pricesRange9 : Holds RankThreeCachedPrices.test 7866 7878 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds RankThreeCachedPrices.test 7878 7884 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7878 6 (by kernel_check_true)

private theorem tile10_1 : Holds RankThreeCachedPrices.test 7884 7890 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7884 6 (by kernel_check_true)

theorem pricesRange10 : Holds RankThreeCachedPrices.test 7878 7890 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds RankThreeCachedPrices.test 7890 7896 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7890 6 (by kernel_check_true)

private theorem tile11_1 : Holds RankThreeCachedPrices.test 7896 7902 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 7896 6 (by kernel_check_true)

theorem pricesRange11 : Holds RankThreeCachedPrices.test 7890 7902 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart78
