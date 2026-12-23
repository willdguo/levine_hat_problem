import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 60957 60989 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60957 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 60989 61021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60989 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 60957 61021 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart309
