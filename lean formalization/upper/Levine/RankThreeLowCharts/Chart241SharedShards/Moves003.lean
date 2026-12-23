import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 48898 48930 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48898 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 48930 48962 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48930 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 48898 48962 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart241
