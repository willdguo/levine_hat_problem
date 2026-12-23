import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 104606 104638 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104606 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 104638 104670 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104638 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 104606 104670 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1026
