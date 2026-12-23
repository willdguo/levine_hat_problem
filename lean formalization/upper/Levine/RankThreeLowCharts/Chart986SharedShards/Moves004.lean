import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 103172 103204 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103172 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 103204 103236 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103204 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 103172 103236 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart986
