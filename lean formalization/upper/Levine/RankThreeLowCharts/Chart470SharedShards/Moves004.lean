import Levine.RankThreeLowCharts.Chart470SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart470
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 75723 75755 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75723 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 75755 75787 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75755 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 75723 75787 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart470
