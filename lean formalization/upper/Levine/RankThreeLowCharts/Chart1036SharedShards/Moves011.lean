import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 106271 106303 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106271 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 106303 106335 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106303 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 106271 106335 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart1036
