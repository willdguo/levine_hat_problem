import Levine.RankThreeLowCharts.Chart470SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart470
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 75787 75819 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75787 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 75819 75827 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75819 8 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 75787 75827 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart470
