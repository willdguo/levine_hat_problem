import Levine.RankThreeLowCharts.Chart766SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart766
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 94519 94551 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94519 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 94551 94583 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94551 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 94519 94583 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart766
