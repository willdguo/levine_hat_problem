import Levine.RankThreeLowCharts.Chart781SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart781
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 96027 96059 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96027 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 96059 96079 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96059 20 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 96027 96079 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart781
