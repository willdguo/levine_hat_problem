import Levine.RankThreeLowCharts.Chart308SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart308
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 60627 60637 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60627 10 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 60627 60637 :=
  tile9_0

end Levine.RankThreeLowCharts.Chart308
