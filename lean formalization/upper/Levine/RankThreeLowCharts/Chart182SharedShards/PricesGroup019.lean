import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile57_0 : Holds RankThreeCachedPrices.test 14854 14860 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14854 6 (by kernel_check_true)

private theorem tile57_1 : Holds RankThreeCachedPrices.test 14860 14866 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14860 6 (by kernel_check_true)

theorem pricesRange57 : Holds RankThreeCachedPrices.test 14854 14866 :=
  (SpaceCensus.CensusTable.join tile57_0 tile57_1)

private theorem tile58_0 : Holds RankThreeCachedPrices.test 14866 14872 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14866 6 (by kernel_check_true)

private theorem tile58_1 : Holds RankThreeCachedPrices.test 14872 14878 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14872 6 (by kernel_check_true)

theorem pricesRange58 : Holds RankThreeCachedPrices.test 14866 14878 :=
  (SpaceCensus.CensusTable.join tile58_0 tile58_1)

private theorem tile59_0 : Holds RankThreeCachedPrices.test 14878 14884 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14878 6 (by kernel_check_true)

private theorem tile59_1 : Holds RankThreeCachedPrices.test 14884 14890 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14884 6 (by kernel_check_true)

theorem pricesRange59 : Holds RankThreeCachedPrices.test 14878 14890 :=
  (SpaceCensus.CensusTable.join tile59_0 tile59_1)

end Levine.RankThreeLowCharts.Chart182
