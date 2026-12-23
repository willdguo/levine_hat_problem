import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 81405 81437 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81405 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 81437 81469 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81437 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 81405 81469 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart516
