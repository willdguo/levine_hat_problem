import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 52792 52824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52792 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 52824 52856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52824 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 52792 52856 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart262
