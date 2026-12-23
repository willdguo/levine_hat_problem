import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 54980 55012 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54980 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 55012 55044 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55012 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 54980 55044 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart264
