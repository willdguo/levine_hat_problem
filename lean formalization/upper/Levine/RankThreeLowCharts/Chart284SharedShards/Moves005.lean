import Levine.RankThreeLowCharts.Chart284SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 57249 57281 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57249 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 57281 57313 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57281 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 57249 57313 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart284
