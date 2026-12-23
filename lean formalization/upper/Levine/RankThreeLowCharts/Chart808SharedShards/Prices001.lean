import Levine.RankThreeCachedPrices
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart808
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds RankThreeCachedPrices.test 41464 41470 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41464 6 (by kernel_check_true)

private theorem tile1_1 : Holds RankThreeCachedPrices.test 41470 41476 :=
  @SpaceCensus.CensusTable.tile RankThreeCachedPrices.test 41470 6 (by kernel_check_true)

theorem pricesRange1 : Holds RankThreeCachedPrices.test 41464 41476 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart808
