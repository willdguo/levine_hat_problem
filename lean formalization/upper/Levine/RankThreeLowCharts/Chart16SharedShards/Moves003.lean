import Levine.RankThreeLowCharts.Chart16SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart16
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 13784 13816 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13784 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 13816 13848 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13816 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 13784 13848 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart16
