import Levine.RankThreeLowCharts.Chart45SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart45
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 20004 20016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20004 12 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 20004 20016 :=
  tile3_0

end Levine.RankThreeLowCharts.Chart45
