import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 48962 48994 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48962 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 48994 49026 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48994 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 48962 49026 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart241
