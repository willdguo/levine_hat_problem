import Levine.RankThreeLowCharts.Chart395SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart395
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 66698 66722 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66698 24 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 66698 66722 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart395
