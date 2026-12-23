import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 101039 101071 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101039 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 101071 101103 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101071 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 101039 101103 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart898
