import Levine.RankThreeLowCharts.Chart1298SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1298
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 112987 113019 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112987 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 113019 113021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 113019 2 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 112987 113021 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1298
