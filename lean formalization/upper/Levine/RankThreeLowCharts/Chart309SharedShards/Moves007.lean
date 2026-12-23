import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 61085 61117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61085 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 61117 61149 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61117 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 61085 61149 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart309
