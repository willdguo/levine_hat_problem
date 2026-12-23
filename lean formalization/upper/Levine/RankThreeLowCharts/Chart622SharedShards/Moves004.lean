import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 86719 86751 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86719 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 86751 86783 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86751 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 86719 86783 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart622
