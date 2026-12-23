import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 81469 81501 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81469 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 81501 81533 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81501 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 81469 81533 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart516
