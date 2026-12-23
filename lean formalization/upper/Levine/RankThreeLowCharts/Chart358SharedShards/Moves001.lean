import Levine.RankThreeLowCharts.Chart358SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart358
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 62452 62467 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62452 15 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 62452 62467 :=
  tile1_0

end Levine.RankThreeLowCharts.Chart358
