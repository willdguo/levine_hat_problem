import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 105095 105127 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105095 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 105127 105159 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105127 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 105095 105159 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1033
