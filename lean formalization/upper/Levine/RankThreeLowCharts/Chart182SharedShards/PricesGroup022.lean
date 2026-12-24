import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile66_0 : Holds RankThreeCachedPrices.test 14962 14968 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14962 6 (by kernel_check_true)

private theorem tile66_1 : Holds RankThreeCachedPrices.test 14968 14974 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14968 6 (by kernel_check_true)

theorem pricesRange66 : Holds RankThreeCachedPrices.test 14962 14974 :=
  (SpaceCensus.CensusTable.join tile66_0 tile66_1)

private theorem tile67_0 : Holds RankThreeCachedPrices.test 14974 14980 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14974 6 (by kernel_check_true)

private theorem tile67_1 : Holds RankThreeCachedPrices.test 14980 14986 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14980 6 (by kernel_check_true)

theorem pricesRange67 : Holds RankThreeCachedPrices.test 14974 14986 :=
  (SpaceCensus.CensusTable.join tile67_0 tile67_1)

private theorem tile68_0 : Holds RankThreeCachedPrices.test 14986 14992 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14986 6 (by kernel_check_true)

private theorem tile68_1 : Holds RankThreeCachedPrices.test 14992 14998 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 14992 6 (by kernel_check_true)

theorem pricesRange68 : Holds RankThreeCachedPrices.test 14986 14998 :=
  (SpaceCensus.CensusTable.join tile68_0 tile68_1)

end Levine.RankThreeLowCharts.Chart182
