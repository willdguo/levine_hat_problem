import Levine.RankThreeLowCharts.Chart450SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart450
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 73548 73580 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73548 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 73580 73612 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73580 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 73548 73612 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart450
