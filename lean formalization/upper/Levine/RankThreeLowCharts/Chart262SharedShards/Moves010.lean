import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 53048 53080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53048 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 53080 53112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53080 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 53048 53112 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart262
