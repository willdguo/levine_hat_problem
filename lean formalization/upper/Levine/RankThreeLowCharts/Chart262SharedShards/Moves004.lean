import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 52664 52696 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52664 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 52696 52728 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52696 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 52664 52728 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart262
