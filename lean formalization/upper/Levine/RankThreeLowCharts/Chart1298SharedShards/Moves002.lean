import Levine.RankThreeLowCharts.Chart1298SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1298
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 112859 112891 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112859 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 112891 112923 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112891 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 112859 112923 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart1298
