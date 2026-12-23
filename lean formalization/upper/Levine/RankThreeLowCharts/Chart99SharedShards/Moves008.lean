import Levine.RankThreeLowCharts.Chart99SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart99
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 33600 33632 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33600 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 33632 33634 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33632 2 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 33600 33634 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart99
