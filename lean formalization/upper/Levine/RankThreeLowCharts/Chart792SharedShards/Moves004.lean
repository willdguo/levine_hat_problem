import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 97129 97161 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97129 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 97161 97193 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97161 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 97129 97193 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart792
