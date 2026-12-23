import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 17646 17678 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17646 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 17678 17710 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17678 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 17646 17710 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart30
