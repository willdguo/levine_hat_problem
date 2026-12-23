import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 95071 95083 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95071 12 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 95071 95083 :=
  tile7_0

end Levine.RankThreeLowCharts.Chart770
