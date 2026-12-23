import Levine.RankThreeLowCharts.Chart25SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart25
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 17110 17142 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17110 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 17142 17174 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17142 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 17110 17174 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart25
