import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 48834 48866 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48834 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 48866 48898 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48866 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 48834 48898 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart241
