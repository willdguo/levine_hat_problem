import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 51904 51918 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51904 14 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 51904 51918 :=
  tile9_0

end Levine.RankThreeLowCharts.Chart260
