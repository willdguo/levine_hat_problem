import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 76508 76524 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76508 16 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 76508 76524 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart473
