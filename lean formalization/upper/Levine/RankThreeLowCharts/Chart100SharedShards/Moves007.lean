import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 34082 34114 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34082 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 34114 34122 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34114 8 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 34082 34122 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart100
