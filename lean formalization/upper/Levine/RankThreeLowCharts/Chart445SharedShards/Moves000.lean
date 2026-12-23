import Levine.RankThreeLowCharts.Chart445SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart445
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 72979 73011 :=
  @SpaceCensus.CensusTable.tile moveAndRange 72979 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 73011 73043 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73011 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 72979 73043 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart445
