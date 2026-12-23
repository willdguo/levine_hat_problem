import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 33954 33986 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33954 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 33986 34018 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33986 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 33954 34018 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart100
