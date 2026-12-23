import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 34018 34050 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34018 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 34050 34082 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34050 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 34018 34082 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart100
