import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 97065 97097 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97065 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 97097 97129 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97097 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 97065 97129 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart792
