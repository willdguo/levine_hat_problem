import Levine.RankThreeLowCharts.Chart441SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart441
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 72567 72599 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72567 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 72599 72631 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72599 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 72567 72631 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart441
