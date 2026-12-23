import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 52600 52632 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52600 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 52632 52664 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52632 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 52600 52664 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart262
