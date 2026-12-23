import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 53304 53336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53304 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 53336 53368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53336 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 53304 53368 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart262
