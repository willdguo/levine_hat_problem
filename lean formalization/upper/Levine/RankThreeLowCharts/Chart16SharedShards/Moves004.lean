import Levine.RankThreeLowCharts.Chart16SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart16
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 13848 13880 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13848 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 13880 13912 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13880 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 13848 13912 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart16
