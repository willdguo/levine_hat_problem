import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 53176 53208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53176 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 53208 53240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53208 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 53176 53240 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart262
