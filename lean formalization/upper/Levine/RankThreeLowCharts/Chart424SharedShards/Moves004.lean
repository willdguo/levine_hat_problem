import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 67859 67891 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67859 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 67891 67923 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67891 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 67859 67923 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart424
