import Levine.RankThreeLowCharts.Chart287SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart287
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 58129 58161 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58129 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 58161 58193 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58161 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 58129 58193 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart287
