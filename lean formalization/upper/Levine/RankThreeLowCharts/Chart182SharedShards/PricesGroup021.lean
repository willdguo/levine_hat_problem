import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile63_0 : Holds RankThreeCachedPrices.test 14926 14932 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14926 6 (by kernel_check_true)

private theorem tile63_1 : Holds RankThreeCachedPrices.test 14932 14938 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14932 6 (by kernel_check_true)

theorem pricesRange63 : Holds RankThreeCachedPrices.test 14926 14938 :=
  (SpaceCensus.CensusTable.join tile63_0 tile63_1)

private theorem tile64_0 : Holds RankThreeCachedPrices.test 14938 14944 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14938 6 (by kernel_check_true)

private theorem tile64_1 : Holds RankThreeCachedPrices.test 14944 14950 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14944 6 (by kernel_check_true)

theorem pricesRange64 : Holds RankThreeCachedPrices.test 14938 14950 :=
  (SpaceCensus.CensusTable.join tile64_0 tile64_1)

private theorem tile65_0 : Holds RankThreeCachedPrices.test 14950 14956 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14950 6 (by kernel_check_true)

private theorem tile65_1 : Holds RankThreeCachedPrices.test 14956 14962 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14956 6 (by kernel_check_true)

theorem pricesRange65 : Holds RankThreeCachedPrices.test 14950 14962 :=
  (SpaceCensus.CensusTable.join tile65_0 tile65_1)

end Levine.RankThreeLowCharts.Chart182
