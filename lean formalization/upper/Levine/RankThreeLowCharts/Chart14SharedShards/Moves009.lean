import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 13572 13592 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13572 20 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 13572 13592 :=
  tile9_0

end Levine.RankThreeLowCharts.Chart14
