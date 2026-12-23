import Levine.RankThreeLowCharts.Chart304SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart304
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 58994 59026 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58994 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 59026 59058 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59026 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 58994 59058 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart304
