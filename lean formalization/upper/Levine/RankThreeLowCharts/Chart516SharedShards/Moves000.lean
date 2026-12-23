import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 80957 80989 :=
  @SpaceCensus.CensusTable.tile moveAndRange 80957 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 80989 81021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 80989 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 80957 81021 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart516
