import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 60829 60861 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60829 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 60861 60893 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60861 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 60829 60893 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart309
