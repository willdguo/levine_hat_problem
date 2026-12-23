import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 37077 37109 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37077 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 37109 37141 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37109 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 37077 37141 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart115
