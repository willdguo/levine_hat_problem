import Levine.RankThreeLowCharts.Chart284SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 56993 57025 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56993 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 57025 57057 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57025 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 56993 57057 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart284
