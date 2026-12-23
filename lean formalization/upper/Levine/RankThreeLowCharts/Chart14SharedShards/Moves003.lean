import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 13188 13220 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13188 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 13220 13252 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13220 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 13188 13252 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart14
