import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 86975 86977 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86975 2 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 86975 86977 :=
  tile8_0

end Levine.RankThreeLowCharts.Chart622
