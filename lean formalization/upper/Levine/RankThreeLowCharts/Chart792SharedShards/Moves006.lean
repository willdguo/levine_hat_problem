import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 97257 97289 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97257 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 97289 97305 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97289 16 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 97257 97305 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart792
