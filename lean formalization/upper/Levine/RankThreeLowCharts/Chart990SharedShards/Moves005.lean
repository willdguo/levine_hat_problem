import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 103604 103626 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103604 22 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 103604 103626 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart990
