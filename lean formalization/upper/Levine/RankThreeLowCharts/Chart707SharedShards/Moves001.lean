import Levine.RankThreeLowCharts.Chart707SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart707
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 91600 91632 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91600 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 91632 91664 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91632 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 91600 91664 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart707
