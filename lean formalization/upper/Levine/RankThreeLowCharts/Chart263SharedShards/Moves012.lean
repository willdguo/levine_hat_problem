import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 54198 54212 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54198 14 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 54198 54212 :=
  tile12_0

end Levine.RankThreeLowCharts.Chart263
