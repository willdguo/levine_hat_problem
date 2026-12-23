import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 37333 37365 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37333 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 37365 37397 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37365 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 37333 37397 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart115
