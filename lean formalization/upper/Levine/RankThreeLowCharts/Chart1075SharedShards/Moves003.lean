import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 108527 108559 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108527 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 108559 108591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108559 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 108527 108591 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1075
