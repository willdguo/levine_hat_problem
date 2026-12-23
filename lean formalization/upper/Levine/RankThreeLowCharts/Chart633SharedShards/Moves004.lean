import Levine.RankThreeLowCharts.Chart633SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart633
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 88587 88591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88587 4 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 88587 88591 :=
  tile4_0

end Levine.RankThreeLowCharts.Chart633
