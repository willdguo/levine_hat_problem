import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 50826 50838 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50826 12 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 50826 50838 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart252
