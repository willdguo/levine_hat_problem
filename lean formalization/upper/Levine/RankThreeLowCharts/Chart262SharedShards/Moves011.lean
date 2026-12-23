import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 53112 53144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53112 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 53144 53176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53144 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 53112 53176 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart262
