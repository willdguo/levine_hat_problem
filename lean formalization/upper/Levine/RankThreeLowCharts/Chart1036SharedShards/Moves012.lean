import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 106335 106367 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106335 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 106367 106399 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106367 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 106335 106399 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart1036
