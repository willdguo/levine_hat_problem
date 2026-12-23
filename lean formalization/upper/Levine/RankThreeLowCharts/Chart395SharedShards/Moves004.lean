import Levine.RankThreeLowCharts.Chart395SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart395
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 66634 66666 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66634 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 66666 66698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66666 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 66634 66698 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart395
