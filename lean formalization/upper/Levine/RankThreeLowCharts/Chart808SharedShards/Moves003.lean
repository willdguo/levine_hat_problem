import Levine.RankThreeLowCharts.Chart808SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart808
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 97824 97856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97824 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 97856 97888 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97856 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 97824 97888 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart808
