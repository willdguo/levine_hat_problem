import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 36885 36917 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36885 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 36917 36949 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36917 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 36885 36949 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart115
