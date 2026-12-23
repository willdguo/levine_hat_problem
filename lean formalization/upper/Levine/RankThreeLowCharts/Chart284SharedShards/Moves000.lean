import Levine.RankThreeLowCharts.Chart284SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 56929 56961 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56929 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 56961 56993 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56961 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 56929 56993 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart284
