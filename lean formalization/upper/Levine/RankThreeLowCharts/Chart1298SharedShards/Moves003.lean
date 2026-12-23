import Levine.RankThreeLowCharts.Chart1298SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1298
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 112923 112955 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112923 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 112955 112987 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112955 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 112923 112987 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1298
