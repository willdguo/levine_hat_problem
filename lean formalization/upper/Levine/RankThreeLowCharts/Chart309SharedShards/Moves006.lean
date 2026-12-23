import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 61021 61053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61021 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 61053 61085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61053 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 61021 61085 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart309
