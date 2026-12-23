import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 108719 108749 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108719 30 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 108719 108749 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart1075
