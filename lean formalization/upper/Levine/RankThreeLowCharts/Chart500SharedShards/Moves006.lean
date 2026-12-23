import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 79550 79582 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79550 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 79582 79610 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79582 28 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 79550 79610 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart500
