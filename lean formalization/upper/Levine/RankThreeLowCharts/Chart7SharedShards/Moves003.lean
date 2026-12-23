import Levine.RankThreeLowCharts.Chart7SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart7
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 11442 11474 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11442 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 11474 11506 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11474 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 11442 11506 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart7
