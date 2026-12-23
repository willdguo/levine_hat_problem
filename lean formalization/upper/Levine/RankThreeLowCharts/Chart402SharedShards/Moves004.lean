import Levine.RankThreeLowCharts.Chart402SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart402
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 66982 67014 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66982 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 67014 67046 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67014 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 66982 67046 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart402
