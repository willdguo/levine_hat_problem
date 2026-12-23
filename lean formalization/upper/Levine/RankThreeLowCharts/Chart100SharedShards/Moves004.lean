import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 33890 33922 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33890 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 33922 33954 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33922 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 33890 33954 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart100
