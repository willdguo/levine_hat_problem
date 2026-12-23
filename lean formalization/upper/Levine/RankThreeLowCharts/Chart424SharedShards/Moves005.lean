import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 67923 67955 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67923 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 67955 67987 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67955 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 67923 67987 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart424
