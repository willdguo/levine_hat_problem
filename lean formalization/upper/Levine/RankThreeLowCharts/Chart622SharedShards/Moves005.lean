import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 86783 86815 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86783 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 86815 86847 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86815 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 86783 86847 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart622
