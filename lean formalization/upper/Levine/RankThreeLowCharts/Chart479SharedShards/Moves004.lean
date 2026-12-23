import Levine.RankThreeLowCharts.Chart479SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart479
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 77073 77105 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77073 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 77105 77137 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77105 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 77073 77137 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart479
