import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 18030 18062 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18030 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 18062 18094 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18062 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 18030 18094 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart30
