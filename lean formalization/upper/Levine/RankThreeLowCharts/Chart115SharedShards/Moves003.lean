import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 36629 36661 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36629 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 36661 36693 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36661 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 36629 36693 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart115
