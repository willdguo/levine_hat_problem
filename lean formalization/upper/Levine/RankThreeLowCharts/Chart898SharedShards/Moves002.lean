import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 100975 101007 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100975 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 101007 101039 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101007 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 100975 101039 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart898
