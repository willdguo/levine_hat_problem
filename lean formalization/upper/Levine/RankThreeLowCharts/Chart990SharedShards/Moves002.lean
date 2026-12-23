import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 103412 103444 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103412 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 103444 103476 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103444 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 103412 103476 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart990
